public class AnimalLocator {
    public String getAnimalNameById(Integer id){
        // Cria o http 
        Http http = new Http();
        // Cria o request http
        HttpRequest request = new HttpRequest();
        // seta o endpoint
        request.setEndpoint('https://th-apex-http-callout.herokuapp.com/animals/' + id);
        // seta o metodo desejado 
        request.setMethod('GET');
        // Cria o response do request
        HttpResponse response = http.send(request);
        
        if(response.getStatusCode() == 200) {
            System.debug('response.getBody() ===> '+response.getBody());
            
            Map<String, Object> responseMap = (Map<String, Object>) JSON.deserializeUntyped(response.getBody());
            System.debug('responseMap ==> ' +responseMap);
        
            Map<String, Object> animal = (Map<String, Object>) responseMap.get('animal');
            System.debug('animal ==> ' +animal);
        
            String name = (String) animal.get('name');
            System.debug('name ==> ' +name);
        
            return name;
        } else {
            return 'erro';
        }
    }
}