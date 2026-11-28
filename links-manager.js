class LinkCard {
    name = "";
    target = "";
    desc = "";
    date = "";
    constructor(name, target, desc, date) {
        this.name = name;
        this.target = target;
        this.desc = desc;
        this.date = date;
    }
}

class Link {
    name = "";
    target = "";
    constructor(name, target, desc, date) {
        this.name = name;
        this.target = target;
    }
}

function linkCardToCard(linkCard){
    return `<div class="linkCard">
                    <a class="linkName" href="${linkCard.target}">
                        ${linkCard.name}
                    </a>
                    ${
                        linkCard.date || linkCard.desc ?
                        `<p class="linkDesc">
                            ${(linkCard.date ? `${linkCard.date}\n<br>` : ``)}
                            ${(linkCard.desc ? linkCard.desc : ``)}
                        </p>` : ``
                    }
            </div>`
}

function listOfLinksToCard(title, linkList){
    list = ""
    linkList.forEach(link => {
        list +=`<li><a class="listLink" href="${link.target}"> ${link.name} </a></li>`;
    });
    return `<div class ="card">
                ${
                    title ?
                    `<div class="linkName">
                        ${title}
                    </div>` : ``
                }
                <ol>${list}</ol>
            </div>`
}

function addCardToCardSet(card, target){
    target.innerHTML += card
}

function addCardsToCardSet(cards, target){
    cards.forEach(card => target.innerHTML += card)
}