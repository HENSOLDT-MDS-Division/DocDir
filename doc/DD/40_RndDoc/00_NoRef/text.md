All processing in DocDir is done, without following the DocDir references.
This is for example the content generation for the DocDir placeholders.
This may lead to different outputs depending on:

- the actual scope (which fragment is built) and
- the stage (which step in the pipeline is built).

If you have documents involved using DocDir references,
 you most likely want to inspect the output of the deploy stage,
 since this one is dereferenced.
