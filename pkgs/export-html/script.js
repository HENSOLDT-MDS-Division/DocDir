function compatibleBrowser() {
  var isChrome = !!window.chrome;
  var isFirefox = typeof InstallTrigger !== 'undefined';
  return isChrome || isFirefox;
}


function onClickFrag(frag) {
  const selectionId = "selected";
  var oldSelection = document.getElementsByClassName(selectionId);
  const selected = frag.classList.contains(selectionId);

  while (oldSelection.length > 0) {
    oldSelection[0].classList.remove(selectionId);
  }

  if (! selected) {
    frag.classList.add(selectionId);
    document.getElementById("details@" + frag.getElementsByTagNameNS("http://www.w3.org/1999/xhtml", "a")[0].id).classList.add(selectionId);
  }
}

function onClickGetLink(lnk) {
  var initial_url = window.location.href;
  var url = initial_url.split( '#' );
  copy(url[0] + '#' + lnk);
}

function copy(text) {
  var dummy = document.createElement("textarea");
  document.body.appendChild(dummy);
  dummy.value = text;
  dummy.select();
  document.execCommand("copy");
  document.body.removeChild(dummy);
}

function collapseNext(thiz) {
  thiz.classList.toggle("active");
  thiz.nextElementSibling.classList.toggle("active");
}

const onClickGotoLatestLink = async(jobset, lnk) => {
  const url = await getLatestLink(jobset);
  if (url) {
    window.location = url + '#' + lnk;
  }
}

const onClickCopyLatestLink = async(jobset, lnk) => {
  const url = await getLatestLink(jobset);
  if (url) {
    copy(url + '#' + lnk);
  }
}

const getLatestLink = async(jobset) => {
  const hydraRegex = /((.*)\/build\/\d+)\/download\/(\d+)\/(.*)/;
  const match = window.location.href.match(hydraRegex);
  if (match && jobsets[jobset]) {
    var job_url = match[1];
    const job_res = await fetch(job_url, {
      method: 'GET',
      headers: {
        'Accept': 'application/json'
      },
	  mode: 'no-cors'
    });
    const job = await job_res.json();
    const job_out = job.buildproducts[match[3]];
	var other_job_url = match[2] + "/job/" + jobsets[jobset] + "/" + job.job + "/latest/";
    const other_job_res = await fetch(other_job_url, {
      method: 'GET',
      headers: {
        'Accept': 'application/json'
      },
	  mode: 'no-cors'
    });
    const other_job = await other_job_res.json();
    const other_job_out = Object.values(other_job.buildproducts)
      .filter(i => i.type == job_out.type && i.subtype == job_out.subtype)[0];
    if (other_job_out) {
      const url = ( other_job_url
        + "download-by-type/"
        + other_job_out.type
        + "/"
        + other_job_out.subtype
        + "/"
        + match[4].replace(job_out.defaultpath, "")
      ).split("#");
      return url[0];
    }
  }
  return null;
}

if (! compatibleBrowser()) {
  window.alert("Your browser is untested! Please use Firefox or Chrome if you encounter any problems.");
}

/*
 * Date getISOString, with respect to the local timezone.
 * https://stackoverflow.com/a/17415677
 */
Date.prototype.toIsoString = function() {
    var tzo = -this.getTimezoneOffset(),
        dif = tzo >= 0 ? '+' : '-',
        pad = function(num) {
            var norm = Math.floor(Math.abs(num));
            return (norm < 10 ? '0' : '') + norm;
        };
    return this.getFullYear() +
        '-' + pad(this.getMonth() + 1) +
        '-' + pad(this.getDate()) +
        'T' + pad(this.getHours()) +
        ':' + pad(this.getMinutes()) +
        ':' + pad(this.getSeconds()) +
        dif + pad(tzo / 60) +
        ':' + pad(tzo % 60);
}

window.onload = async() => {
  const hydraRegex = /((.*)\/build\/\d+)\/download\/(\d+)\/(.*)/;
  const match = window.location.href.match(hydraRegex);
  if (match) {
    var build_url = match[1];
    const job_res = await fetch(build_url, {
      method: 'GET',
      headers: {
        'Accept': 'application/json'
      },
	  mode: 'no-cors'
    });
    const job = await job_res.json();
    const jobset_url = match[2] + "/jobset/" + job.project + "/" + job.jobset;
    const job_url = match[2] + "/job/" + job.project + "/" + job.jobset + "/" + job.job;
    const date = new Date(job.stoptime * 1000);
    document.getElementById("hydra-jobset-name").innerHTML =
      "<a href=\""
      + jobset_url
      + "\">"
      + job.jobset
      + "</a>:<a href=\""
      + job_url
      + "\">"
      + job.job
      + "</a> <a href=\""
      + build_url
      + "\">("
      + date.toIsoString()
      + ")</a>";
  }
}

// nav bar position highlighter
window.addEventListener('DOMContentLoaded', () => {
  const breadcrumbs = document.getElementById("breadcrumbs");
  const options = {
    // avoid intersection hidden under navbar and footer
    rootMargin: "-60px 0px",
  };
  const observer = new IntersectionObserver(entries => {
    entries.forEach(entry => {
      const id = entry.target.querySelectorAll(".embedded > .anchor")[0].getAttribute('id');
      if (entry.intersectionRatio > 0) {
        breadcrumbs.querySelector(`a[href$="#${id}"]`).parentElement.classList.add("active");
      } else {
        breadcrumbs.querySelector(`a[href$="#${id}"]`).parentElement.classList.remove("active");
      }
    });
  }, options);

  // Track all sections
  document.querySelectorAll('section').forEach((section) => {
    observer.observe(section);
  });

});
