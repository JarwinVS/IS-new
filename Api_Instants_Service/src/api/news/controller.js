const repo = require('./repository');

/**
 * esta funcion inserta una noticia
 * @param {NewsName}// nombre de la noticia 
 * @param {NewsDescriptions}//descripcion de la noticia 
 * @param {Service_IdService}//id del servicio 
 * @param {NewsDateHour}//fecha de la noticia 
 * @param {FkTypeNews}//id del tipo de noticia 
 * @returns Transacion Exitosa
 */
const postNews = async (req, res) => {
  try {
    const {
      NewsName,
      NewsDescriptions,
      Service_IdService,
      NewsDateHour,
      FkTypeNews
    } = req.body;
    const data = await repo.postNews(
      NewsName,
      NewsDescriptions,
      Service_IdService,
      NewsDateHour,
      FkTypeNews
    );
    if (data != "") {
      res.status(200).send({ message: 'Transacción Exitosa' });
    } else {
      res.status(500).send({ message: 'Datos incorrectos' });
    }
  } catch (error) {
    res.status(500).send({ message: 'Datos incorrectos' });
  }
};

/**
 * obtiene los datos de las noticias deacuerdo a la ciudad 
 * @param {ciudadService} // nombre de la ciudad
 * @returns datos de noticias
 */
const getNews = async (req, res) => {
  try {
    const {ciudadService} = req.params;
    const data = await repo.getNews(ciudadService);
    if (data!="") {
      res.status(200).send(data);
    } else {
      res.status(200).send("no hay datos para mostrar");
    }
   
  } catch (error) {
    res.status(500).send({ message: error });
  }
};

/**
 * obtiene los datos de las noticias de un usuario
 * @param {IdPerson} 
 * @returns datos de noticias
 */
const getNewsUser = async (req, res) => {
  try {
    const {IdPerson} = req.params;
    const data = await repo.getNewsUser(IdPerson);
    if (data!="") {
      res.status(200).send(data);
    } else {
      res.status(200).send("no hay noticias para mostrar");
    }
   
  } catch (error) {
    res.status(500).send({ message: error });
  }
};

/**
 * obtiene los datos de los tipos de noticias 
 * @param {} 
 * @returns datos de tipos de noticia 
 */
const getTypeNews = async (req, res) => {
  try {
    const data = await repo.getTypeNews();
    res.status(200).send(data);
  } catch (error) {
    res.status(500).send({ message: error });
  }
};

/**
 * cambia el estado de la noticia a inactiva "I"
 * @param {IdNews} // id de la noticia
 * @returns Noticia eliminada correctamente
 */
const deleteNews = async (req, res) => {
  try {
    const {IdNews} = req.params;
    const data = await repo.deleteNews(IdNews);
    if (data!="") {
      res.status(200).send({ message: 'Noticia eliminada correctamente' });
    } else {
      res.status(200).send("no hay datos para mostrar");
    }
   
  } catch (error) {
    res.status(500).send({ message: error });
  }
};

/**
 * actualiza algunos datos de la noticia deacuerdo con el id de la noticia
 * @param {NewsName} // nombre de la noticia
 * @param {NewsDescriptions} // descripcion de la noticia
 * @param {NewsDateHour} // fecha de la noticia
 * @param {IdNews} // id de la noticia
 * @returns Noticia actualizada correctamente'
 */
const updateNews = async (req, res) => {
  try {
    const {
      NewsName,
      NewsDescriptions,
      NewsDateHour,
      IdNews
    } = req.body;
    const data = await repo.updateNews(
      NewsName,
      NewsDescriptions,
      NewsDateHour,
      IdNews
    );
    if (data != "") {
      res.status(200).send({ message: 'Noticia actualizada correctamente' });
    } else {
      res.status(500).send({ message: 'Datos incorrectos' });
    }
  } catch (error) {
    res.status(500).send({ message: 'Datos incorrectos' });
  }
};

module.exports = {postNews, getNews, getTypeNews, deleteNews, updateNews, getNewsUser };
