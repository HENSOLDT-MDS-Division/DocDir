# Pipeline Stages

The pipeline shown above has ordered stages and types stored in a pipeline state.
Stages are the functions which transform the current pipeline state into a new state (rounded rectangles).
Types are defined data formats that are produced by the pipeline (rectangles).

The pipeline consists of basically three transformation types:

* `A -> A`  
  A transformation from type `A` to type `A`.
  For example, the `docdir-env` stage consumes a `store` and produces a `store`.
* `A -> B`  
  A transformation from type `A` to type `B`.
  For example, the `store` stage consumes a `workdir` and produces a `store`.
* `[A] -> A`  
  A transformation from a list of type `A` to one instance of type `A`.
  For example, the `mergedStore` stage consumes all produced `store`s so far and produces one merged `store`.

The concrete transformation's outputs are accessible by the stage's name.
Additionally, the outputs, produced by each stage, are added to the list of outputs of the specific type.
For compose-ability the pipeline stages use the last produced output of the desired type (`A -> A` or `A -> B`) or consume all the produced outputs of the desired type so far (`[A] -> A`).
So the pipeline can be customized at any point by relying on just specific output types, that stages know how to process (see "Customization Example" above).
