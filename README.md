# IslandBook routing service

1. Create a separate GitHub repository named islandbook-routing. Upload the
   Dockerfile at the repository root and commit it. This is independent of the
   existing IslandBook website repository.
2. In Render, select New > Web Service and connect the islandbook-routing
   repository. Select Docker as the runtime. Keep the Dockerfile at the root
   and leave the Docker Command and HTTP Health Check Path blank.
3. Choose an instance plan and deploy. When Render reports Live, copy the
   public HTTPS URL it assigns to this service.
4. Open the existing IslandBook website backend's Environment settings. Set
   DELIVERY_ROUTER_URL to the routing service's HTTPS base URL and choose
   Save and deploy.
5. When the backend is live, open Ahzaya's cart and select Grace Bay. Check
   that the delivery fee and order total show dollar amounts.

The Docker build downloads the Turks and Caicos OpenStreetMap extract and
prepares it for car routing. Map data © OpenStreetMap contributors under ODbL.
https://www.openstreetmap.org/copyright
