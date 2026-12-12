# Project Overview
This project is to create an alternative database of craftable Gundam figures with a cross-functional search system, allowing customers to perform advanced searches using both the search engine and sorting system on the [official site](https://gundamplacestore.com/) of The Gundam Place Store. 

## A. Project Description
The project scope is to target both Gundam professional artists (known as hobbyists) and newcomers, giving customers a better experience in Gundam discovery and addressing the lack of product information. In addition, customers can discover various Gundam figures from different universes using a sorting system in this database. The content of this project specifies four main criteria in the database.

### 1. Product Details
The prerequisites for a product are the product name, providers, price, and unit, which indicate the availability of each product. In detail, the product supplement will be from various manufacturers and company providers (named the brand). Products can be classified according to the product’s height scale and crafting complexity (known as the grade) or divided into different product brands. However, each product must be unique, indicated by the product ID (assigned by providers) from The Gundam Place Store.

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

## B. Limitation
The main restrictions of online marketing are shipping delays or product failures. According to the return and refund policies of The Gundam Place Store, customers can perform order cancellations after purchase or by email within 14 days (The Gundam Place Store, 2020). However, The Gundam Place Store will not ensure product quality after shipment (The Gundam Place Store, 2020). Customers can also request product returns based on several conditions (The Gundam Place Store, 2020). To avoid this redundancy, customers should consult product prices using this database before purchasing.

In addition, this database will only serve as a highly detailed list of craftable Gundam products. Within the project scope, this database does not contain any associated data on other products (including Gundam figures in mecha-action figures, hobby suppliers for Gundam decor, and the Gundam add-ons for customization). Therefore, customers should consider which products they are interested in before navigating through this database.

### 1. Database Details
#### a. Entity Relationship
For the concept of this design, this database is a modified version of the original database of the online store, designated as The Gundam Place Store. The only expansion is the name declaration, in which customers can find products based on mecha ID and series ID instead of product grade and brand. The following pages will analyze the data types of each field in each table, with priority notes for naming conventions. The diagram below is the outline of the database for this project, separated into 3 main sections:
* Red: The Gundam Place Store’s Management - Associated with product details and storage management.
* Yellow: Delivery Process - Relationships between customers, their orders, and shipments.
* Green: Name Declaration - Special sorting system to find a specific Gundam based on mecha ID and Series ID. 
<img width="1166" height="542" alt="image" src="https://github.com/user-attachments/assets/26efc8c6-412a-446f-80d9-0604356e5006" />

#### b. Table Definition of Series and Mecha
| Field	for Table "Series" | Data Type     | Note |   | Field	for Table "Mecha" | Data Type    | Note                  |
| ------------------------ | ------------- | ---- | - | ----------------------- | ------------ | --------------------- |
| Series ID                |	VARCHAR (10) | PK   |   | Mecha ID                |	VARCHAR (50) | PK                    |
| Series Name	             | VARCHAR (50)  | 	    |   | Mecha Name              | VARCHAR (50) |                       |
| Timeline                 | VARCHAR (50)  |      |   | Series ID               |	VARCHAR (10) | FK from Table: Series |

For model frames and mecha names, this field might require additional data from an official list of mobile weapons for the specific model frames and a general list of Gundam timelines, referenced to the fan-made wiki on Fandom - The Gundam Wiki. The mecha ID will be a combination of model frame codes and the first letters of each word in the Gundam nicknames. To simplify, the mecha ID will represent the Gundam figures instead of determining both model frames and the mecha name as the primary key. This technique can also apply to the series ID if that series contains remaining words. For instance, the sub-series Gundam Seed Astray in Cosmic Era 71 will be named CE71-A. The example below is the full name of a Gundam figure that occurred in a specific series:

| Mecha ID  | Model Frame         | Mecha Name    |	Series ID | Series Name            | Timeline  |
| --------- | ------------------- | ------------- | --------- | ---------------------- | --------- |
| XGF-02-GL | XGF02               |	Gundam Lfrith | AS101     | The Witch from Mercury | Ad Stella |

#### c. Table Definition in Gundam Place Store’s Management
| Field	for Table "Product | Data Type	  | Note                     |
| ------------------------ | ------------ | ------------------------ |
| Product ID               | VARCHAR (20) |	PK from SKU              |
| Mecha ID	               | VARCHAR (20)	| PK, FK from Table: Mecha |
| Grade                    | VARCHAR (20) |                          |	
| Brand                    | VARCHAR (50) | Currency: Dollar         |
| Price                    | INT	        |                          |
| Unit                     | INT          |                          |

Based on the instructions above, the product ID must be the SKU provided by The Gundam Place Store for each product, whereas the store ID will be a combination of the short-term of The Gundam Place Store (TGPS) with six random digits attached at the end of the code. The example below is a High-Grade figure named Gundam Lfrith and is provided by Bandai:

| Store ID   | ProductID  | Mecha ID  | Grade      | Brand	| Price |	Unit |
| ---------- | ---------- | --------- | ---------- | ------ | ----- | ---- |
| TGPS979722 | BAN5062944 | XGF-02-GL |	High-Grade | Bandai | 24.99	| 0    |

#### d. Table Definition in Delivery Process
| Field	for Table "Shipper" | Data Type     | Note |   | Field	for Table "Customer" | Data Type    | Note |
| ------------------------- | ------------- | ---- | - | --------------------------- | ------------ | ---- |
| Shipper ID                |	VARCHAR (10)  | PK   |   | Customer ID                 | VARCHAR (50) | PK   |
| Shipper Name	            | VARCHAR (20)  | 	   |   | Customer Name               | VARCHAR (50) |      |

For the table named shipper, the shipper ID will be designated by four random letters and six random digits. It should be noted that, unlike employees, their role is temporary as they can be replaced. However, shippers are only assigned by The Gundam Place Store. For these reasons, customers should report product status to customer service via the hotline or email of The Gundam Place Store.

For the table named customer, to simplify, the customer ID will be the customer’s email, which the customer can register on the online store of The Gundam Place Store. The customer's email can be a personal or business email. To meet this requirement, customers should provide at least their email address to stay in touch with The Gundam Place Store. The customer name, in contrast, will be suggested as an optional slot to identify themself.

| Field	for Table "Delivery " | Data Type    | Note                        |
| --------------------------- | ------------ | --------------------------- |
| Order ID                    |	VARCHAR (10) | PK                          |
| Customer ID	                | VARCHAR (10) | PK, FK from Table: Customer |
| Product ID	                | VARCHAR (20) | FK from Table: Product      |
| Shipper ID	                | VARCHAR (10) | FK from Table: Shipper      |
| Quantity                    |	INT          |                             |	
| Note                        |	VARCHAR (10) |	                           |

There are two notes for the order ID and the delivery note. The order ID will always be randomized and unique. The delivery note will record the delivery process, which is based on the milestones below:

| Completed |	In Process | Ordered | Returned |
| --------- | ---------- | ------- | -------- |
| Customers have received the order. | The shipment is performing! (No later than 14 days) | Customers have purchased the order. | Any order after canceling or being returned (Within 14 days) |

