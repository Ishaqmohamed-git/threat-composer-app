

# N1 build section


# Specifying the base image
FROM node:24-alpine AS build

# Directory for susbsquent instructions
WORKDIR /app

# Adding the following dependecies inside the code
COPY package.json yarn.lock ./

# Downloading the dependencies
RUN yarn install

# Copying the rest of the code
COPY . . 

# Creating static production files
RUN yarn build


# N2 Runner Section 

# Specifying the base image : Multi Stage Build
FROM node:alpine

# Following subsquent instructions 
WORKDIR /build

# Copying the compiled frontend assets
COPY --from=build /app/build ./build

# Installing package globally called serve
RUN yarn global add serve

# Exposed ports 
EXPOSE 3000

# Increasing security non-root user
RUN addgroup -S app && adduser -S app -G app

# Switch to non root user
USER app

CMD ["serve", "-s", "build" ]

