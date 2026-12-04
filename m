Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796426359;
	b=Mijp/8n46MviHNFITcVBqWMymGLEZ/S9tYD/YxXXoBzm1WxW65WTQpT+1waBJkZ14Kvz
	 aTeO6zxONOGIEDJCON/vZcyMGR3/4zW8C9HWssKN9t3sKVw+BlW1E76wzUWuZKR7tkqpj
	 obP+bTycGugOpLhz7eAIVI5dAWMXJ25YYWJMW/KHlEWsJDrhzwuo8ey43Tl7ynl99OX7N
	 b3YQGNWQpt6zhQW7mPfBSziIPdUejwrZCF/Krgn8wkYKB5mFIBjS5+E7vtD57TzuPfIry
	 isz6NtvDLWEBBKLWonAT2KkQfIdRfaexsfjH+Hj2scNMlCUMzRsqQDEjxAp91JvAZ2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796426359;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=BU9jcQblcKB2wLI25o/UXrd5D8l9ELFkIu4EJD24G3A=;
	b=XXBCij6WPUgWgL1PRkjdIUstAgYfIS+p0voggunofVoC5VVohKm5QBt7toWcrVvt/Dpo
	 1CMhYMcrhoDZACMNYixACY6wXKTN/xmYwqQUmHeP7HQ3SEzOaUqIB7HVCR2Rl8rGNH85A
	 rsr/SpkqEvR7kAboaCmZ+a+JMvTJNqp/rAEU52KN9PVVU/hqP5PUlzqmf52Y2wDTrlrec
	 tQZZ60yDu+6bLcKX6fqwfXwyFScmkZ2quFp1wZUZAVZwV73QuRE7KVRdSWMSCord7qK2y
	 kmmQdiqw6JIvMcTNID+xTbdH7vI7k1ZzdqCZojD3TKCnO+4io8pwVQtg+IDA5oGezyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OyLx4jth;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C62E3606A32D
	for <linux-pci@vger.kernel.org>; Fri,  4 Dec 2026 23:19:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C62E3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OyLx4jth
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f0621eec70so11243645ad.2
        for <linux-pci@vger.kernel.org>; Fri, 04 Dec 2026 15:19:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796426358; x=1797031158; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=BU9jcQblcKB2wLI25o/UXrd5D8l9ELFkIu4EJD24G3A=;
        b=OyLx4jthb24GQsF3Ns6ariPkPOYACaA2X+Ggenfrshyjj/KDCyPIDmnLtg430oN18v
         X3oj0D+yPmN+/8/QpOvtlaOiolxrhjCctomGBFLzu+LBl77vlnnlCNobcweiMi6uRECo
         pyAdQAaOl5vzjh3fMNUCkP/FoBaf9r6IAB/5kjuFCd3W534mtk5jwmQtuLKnUKYuJIbL
         zyLqWHN07wrqdH56BdKj3xWy4LaRC/QkQgtjV2HK0mNnmRcAWtwEumoMnXfqaJTiu10w
         AZfW020nBYYRocz9YJ8eC/f2GNmZ0l3H63eb4KD7nDSACR3xVPSGv7mne60Q6uuryFm1
         m3Ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796426358; x=1797031158;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BU9jcQblcKB2wLI25o/UXrd5D8l9ELFkIu4EJD24G3A=;
        b=HKSPBrTfXUDL6Dlgye/Gsx3Mf6o6K4yozOZu0T4MVr00rhohRT3tqpLOpE9B2tA4qH
         9fhyL2Tq4eqRQY0Syfa/u3/xf7fv765+p/qyvtjXj5gW2zHomgImVMUb61koWjCAMdyX
         yvNds8FOQfz+tGGsJyJvYhiHL9rsU9j9jKIJ8H2v4X1VlJGZ8txY4iNh/yhJ22Zr1GpO
         eTgAJ3r301TzHHubt4PtD5heYk7HzFn4fqvvJIzrd4ajyk95t3WmJUV0g/qjQKwUR7O6
         HULZIRjDiyusZRSecu+BCQWOegnYWC/tvQqIdPp7XU5mdNIHPZaMtOLgjhsriumpDvcS
         ap7Q==
X-Forwarded-Encrypted: i=1; AL+hErGFQGMLCGpMLMr0G2Op+f2LCOh1zShUMJq6syeLdcQEm1vBTuGUY7QnzH8efv/aR3kW5oqLLj6y88k=@vger.kernel.org
X-Gm-Message-State: AB4q+uFKh0o764OuOgX7phTSszxzqWMufXsLELyyK2ZTa7cxuA6v0HqB
	YlYakR3McZmq1qaTndfHpWjgIuQJdBEkZfkOVS3oFm4raXSl3gPAYhQdI6rsimT5ZA==
X-Gm-Gg: AZFdTZdDhFGnrqZIyGNOOhRnOHgSGvxZ+1dnuEmiBCCDoJvLuSjev5CVmOBXByMNEXz
	U2ORVfNTSTvf2tMzkw/xXPRUBn9hctjKz1LwJ6bDT7ZuM/2mMGQD2iE4B3NGMho10/CUqj9a9uw
	jRyXbXS3D49AegUJzsP8BpqTYVO98TLOpsdvsJ/Y+ij8QE4NSAN9mdMf3WPqlY5Xz76Oj02lPB9
	R9Y7FUx0nKwttGtNo8jroP0OaqhIoPCML99UZQgmShUCLJxavct1X+KcsZqFh2/eNluMB1IQr/K
	QV706GOq1rQ6s4v7DRiv0Fm7x9PIr0xN2BJw4kL5z3C1CPnQ2f4avU0vDKgh40ENucJh/r4iabL
	ab+UAUrBif3plIFRoeo+NQ7mnmlTDcjqik23yQ6+ij15RmgxIOAztElVpcaQdpHYt/bzf400w38
	W/FSTAMnYP2OYdaTDy9rKJoP8wsZ5OjZk2rN6c9PgH6MSBhvs13tJGF7n6HJQWYx83Bc0zxPqbd
	i0btLx7ZoAJNn/AXWpmam10Rt9hedUmHq6DySULcbksACAjc2+lK11KTrfOMM8LiR895cLJ/BvS
	b4trzSB8RaKjmoeHLivBpZLPTJ5VpOMRpTa2Co2hGB/HPlwom39Pm1QXmFqkoxEJ
X-Received: by 2002:a17:903:9cf:b0:2ef:dc24:c71f with SMTP id d9443c01a7336-2f1ba22acfcmr32820355ad.56.1796426357407;
        Fri, 04 Dec 2026 15:19:17 -0800 (PST)
Received: from localhost (33.79.127.34.bc.googleusercontent.com. [34.127.79.33])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b793f321sm19387825ad.46.2026.12.04.15.19.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 15:19:16 -0800 (PST)
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 04 Dec 2026 15:19:16 -0800
Message-Id: <DNCBZV1ZN5K6.1MC04V06PFBJV@google.com>
Cc: <kexec@lists.infradead.org>, <linux-doc@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-mm@kvack.org>,
 <linux-pci@vger.kernel.org>, <linuxppc-dev@lists.ozlabs.org>, "Alexander
 Graf" <graf@amazon.com>, "Alex Williamson" <alex@shazbot.org>, "Bjorn
 Helgaas" <bhelgaas@google.com>, "Jason Gunthorpe" <jgg@nvidia.com>,
 "Jonathan Corbet" <corbet@lwn.net>, "Josh Hilke" <jrhilke@google.com>,
 "Mahesh J Salgaonkar" <mahesh@linux.ibm.com>, "Mike Rapoport"
 <rppt@kernel.org>, "Oliver O'Halloran" <oohall@gmail.com>, "Pasha Tatashin"
 <pasha.tatashin@soleen.com>, "Pratyush Yadav" <pratyush@kernel.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Samiullah Khawaja" <skhawaja@google.com>,
 "Shuah Khan" <skhan@linuxfoundation.org>, "Vipin Sharma"
 <vipinsh@google.com>
Subject: Re: [PATCH v2 02/17] PCI: Add an offset-indexed store for saved
 capability registers
From: "David Matlack" <dmatlack@google.com>
To: "Lukas Wunner" <lukas@wunner.de>, "David Matlack" <dmatlack@google.com>
X-Mailer: aerc 0.21.0
References: <20261106004218.604799-1-dmatlack@google.com>
 <20261106004218.604799-3-dmatlack@google.com> <axKvTxQBpof4aS5u@wunner.de>
In-Reply-To: <axKvTxQBpof4aS5u@wunner.de>

On Fri Dec 4, 2026 at 4:17 AM PST, Lukas Wunner wrote:
> On Fri, Nov 06, 2026 at 12:42:03AM +0000, David Matlack wrote:
>> Embed the bitmap in struct pci_dev rather than allocating it. Every
>> device needs one during enumeration, so allocating it separately saves
>> nothing and only adds a failure path that every caller has to tolerate.
>> The values remain the one allocation, since their number is not known
>> until enumeration is complete.
>
> Pardon for being dense, but I don't understand the last sentence
> in that paragraph at all.

Oof, that sentence is terrible :)

I meant to say that the memory that holds the saved capability register
values in the store is still dynamically allocated, since the amount of
memory needed isn't known until pci_init_capabilities().

>> +++ b/include/linux/pci.h
>> @@ -334,6 +334,35 @@ struct pci_vpd {
>>  	u8		cap;
>>  };
>> =20
>> +/*
>> + * Reservations are tracked for the largest configuration space a devic=
e can
>> + * have, since quirks can still change pci_dev.cfg_size after the devic=
e has
>> + * been enumerated.
>> + */
>> +#define PCI_CFG_SPACE_EXP_DWORDS	(PCI_CFG_SPACE_EXP_SIZE / sizeof(u32))
> [...]
>> +	unsigned long	dword_map[BITS_TO_LONGS(PCI_CFG_SPACE_EXP_DWORDS)];
>> +};
>> +
>>  struct irq_affinity;
>>  struct pcie_bwctrl_data;
>>  struct pcie_link_state;
>> @@ -521,6 +550,7 @@ struct pci_dev {
>>  	spinlock_t	pcie_cap_lock;		/* Protects RMW ops in capability accessors=
 */
>>  	u32		saved_config_space[16]; /* Config space saved at suspend time */
>>  	struct hlist_head saved_cap_space;
>> +	struct pci_saved_caps saved_caps; /* Saved capability registers */
>
> A few thoughts:
>
> * The first 64 bytes of config space (the Type 0 or Type 1 Configuration
>   Space Header) are already stored in saved_config_space[].
>   Yet saved_caps allocates bits for those dwords.  It would be nice
>   to replace saved_config_space[] with the new store for consistency
>   and to avoid wasting those bits in saved_caps.

Agreed, I'll do that in v3. And I'll keep it embedded so that it's
guaranteed to exist like today.

Since the store will no longer hold only capability registers, I'll also
rename it, e.g.  to struct pci_saved_config and saved-config.c.

> * Conventional PCI and PCI-X Mode 1 devices only have 256 bytes of
>   config space.  Can we somehow avoid allocating the extra
>   (4096 - 256) / 4 =3D 960 bits =3D 120 bytes?  Or do you think that's
>   not worth it?  If you think it's not worth it, maybe document that
>   design decision in the commit message?

Yes, I think we can. Looking at it again, the comment above is wrong:
the quirks that change cfg_size are all early or header fixups, which run
before pci_init_capabilities(). So in v3 I'll allocate the bitmap there,
sized by cfg_size, instead of embedding it in struct pci_dev. If the
allocation fails, the device just ends up with no saved capability
state, the same as when allocating the values fails today, and the
header is still saved since it stays embedded.
