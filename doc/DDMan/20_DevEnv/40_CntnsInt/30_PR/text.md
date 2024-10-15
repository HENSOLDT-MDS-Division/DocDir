# Pull Requests

The hydra project `<repo-name>-pull-request` has the following jobset:

* a jobset for each Pull Request opened in this Bitbucket repo.
  The build results are reported back to Bibucket via the build API and code-insight API.
  You can configure Bitbucket Code Insights to require the following reports for basic merge checks:
  * `eval-inputs` to ensure, that you flake's `hydraJobs` can be evaluated without errors.
  * `final-job` to ensure, that all jobs could be build successfully.
