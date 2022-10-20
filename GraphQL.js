import { GraphQLClient } from "graphql-request";

export async function GraphQLProvider(query, variables) {
  const graphQLClient = new GraphQLClient(
    "http://localhost:8080/routinesapi/graphql",
    {
      headers: {
        "Content-Type": "application/json",
        Accept: "application/json",
      },
    }
  );

  const data = await graphQLClient.request(query, variables || {});
  return data;
}
