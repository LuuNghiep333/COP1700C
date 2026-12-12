# Project Overview
This project is to create an alternative database of craftable Gundam figures with a cross-functional search system, allowing customers to perform advanced searches using both the search engine and sorting system on the official site of The Gundam Place Store. 

## A. Project Description
The project scope is to target both Gundam professional artists (known as hobbyists) and newcomers, giving customers a better experience in Gundam discovery and addressing the lack of product information. In addition, customers can discover various Gundam figures from different universes using a sorting system in this database. The content of this project specifies four main criteria in the database.

### 1. Product Details
The prerequisites for a product are to provide the product name, providers, price, and unit, which indicate the availability of each product. In detail, the product supplement will be from various manufacturers and company providers (named the brand). Products can be classified according to the product’s height scale and crafting complexity (known as the grade) or divided into different product brands. However, each product must be unique, indicated by the product ID (assigned by providers) from The Gundam Place Store.

### 2. Customer Order
The precondition for a product is to provide the product name, providers, price, and unit, which indicates the availability of each product. In detail, the product supplement will be from various manufacturers and company providers (named the brand). Products can be classified according to the product’s height scale and crafting complexity (known as the grade) or divided into different product brands. However, each product must be unique, indicated by the product ID (assigned by providers) from The Gundam Place Store.

### 3. Shipping Management
Once the customers complete the purchase, shippers will be assigned to deliver the products by The Gundam Place Store. Each shipper will receive one unique ID from The Gundam Place Store (named the shipper ID). Each shipper can deliver to different customers for many orders. The provider’s role is to supply products for The Gundam Place Store, not to deliver products to customers. Because of this factor, instead of contacting the providers, customers should contact the customer service of The Gundam Place Store to make purchase requests.

### 4. Gundam Definition
Each mecha has a diverse identification. A mecha’s name is a combination of model frame codes and its nickname. Mecha can take place in various universes (named the series). Each universe can occur on many different timelines. Virtually, each mecha should be diversified, not identical. The only exception is the difference in their unique identity. Therefore, each model will receive one mecha ID specified by the data designer. For example, the first table below is a full development of ASW-G-08 models, aka the Gundam Barbatos, and the second table below is Gundam models with the nickname “Freedom” in different timelines.

| Post Disaster            | Post Disaster | Post Disaster  |
| ------------------------ | ------------- | -------------- |
| <img width="600" height="900" alt="image" src="https://github.com/user-attachments/assets/54efd867-a673-4491-b94e-034b7587df60" /> | <img width="600" height="900" alt="image" src="https://github.com/user-attachments/assets/72e132bc-50c9-4552-88ff-1fc1b44c82d6" /> | <img width="600" height="900" alt="image" src="https://github.com/user-attachments/assets/61956ddc-bd7f-4b0b-ae3d-13eca8fd3b9e" /> |
| ASW-G-08 Gundam Barbatos | Lupus Ver.    | Lupus Rex Ver. |

| Cosmic Era               | Universal Century | Future Century           |
| ------------------------ | ----------------- | ------------------------ |
| <img width="600" height="900" alt="image" src="https://github.com/user-attachments/assets/3350b272-a906-4acc-8b66-93b55647df09" /> | <img width="600" height="900" alt="image" src="https://github.com/user-attachments/assets/59bdbf94-a8b8-4646-a3bb-b083f596c913" /> | <img width="600" height="900" alt="image" src="https://github.com/user-attachments/assets/a8f2add0-7a0e-46d3-8e65-ac615d562095" /> |
| ZGMF-X10A Freedom Gundam | RGM-196 Freedom   | GF7-023NA Gundam Freedom |
