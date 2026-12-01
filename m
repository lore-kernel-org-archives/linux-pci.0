Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796132055;
	b=NP+lvYJ8/bA9eOzqvTjgvjLb7Nm8jAW6haonoU85YwxoA085VFZWViTI4evtOaUgGBJR
	 0vcsNG3NjQ7gDd14PuJcoGYN2FG+fYul3CFgzar6HjnT+om4RgWK2ywBO7Vottcb6VRhr
	 guPzRv00FGCFl8Dpxe7Ib1bdYJMCMw5NVB+TdTxB43VJT9E7UCufnCsb9dFRklFES/Z3s
	 xp20EjKMNhShrEz4XSGgvf3vlkf6/Gk18Uy8nYvATwqRwTf6DTYTMsXgiAdh2+vVzRb35
	 YHTfs/HkIaI+lwTYHl5qQ8iTgdXo2P2zdSZnM/awT5GvGqtCrGgU/iHa4xGVq3C/QVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796132055;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Gb+GlhsqgT0L95+7y93unAx9DaB8iQ3xxO8JErluKpc=;
	b=E5mzzu1Bo9r7tHq4RlEbBMT6B8ohVQrBUT2kOsB7nhMIZI6COLItPVhMWPHsVhRxYbCV
	 jLj8BCh4OmESCvkbJ5JoLZ0HXeto36w6lyEAWQq1RESU0pOjc2QZs3VTcLLSjGjIJGNNg
	 OlsnIj60bKuvBNle066OhKLq88tH3k+jcSUhcLKyWffleyNQl12vyjrVc0LVPp4+3q8PD
	 Jughw76rPjcnY0BRq7vBRX5zESE198o2wE2ch/1hzJ5k81VHhBQge/UKKAOlJAEo+tQF5
	 vRw/xrZQpE+OxfqKl9yua2xXT4OUrl4e4RcF91TMjOBictJFY8OVrmQoB4CJ4hqDFfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=XTHPOKHM;
	arc=none smtp.remote-ip=209.85.219.42
Received: from mail-qv1-f42.google.com (mail-qv1-f42.google.com [209.85.219.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC9E8606A68E
	for <linux-pci@vger.kernel.org>; Tue,  1 Dec 2026 13:34:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC9E8606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=XTHPOKHM
Received: by mail-qv1-f42.google.com with SMTP id 6a1803df08f44-92182125ec0so61979906d6.2
        for <linux-pci@vger.kernel.org>; Tue, 01 Dec 2026 05:34:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796132054; x=1796736854; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Gb+GlhsqgT0L95+7y93unAx9DaB8iQ3xxO8JErluKpc=;
        b=XTHPOKHMwqUtLyhnz9UTSbISkZu/w3vhuZXdQ2UiUAQIyeEpEWRkby4mdH0xLWKFi/
         j+L0MYL2CgZjzlw+ipRAtkL1+zZiWpnjIR1JTWumw4gAO/gU0aHf9fGQtitIUAzjvcVd
         szEpjIw8reDjDQ6CKwCWEmQRwox6GKi7qefTT6O4tPZ3Wc5jTUYDrSGhxS70MEwONDRu
         26ND8LRnTgwHTuVrUJujAy453517m46z2a6aC9TEU/3TPDLMdtcKIu739qGIzvmUICLj
         9s4oBIb8XVWS2DXJXapTv7JOk8RUUY8U2XzG4ck+uD+ob+fShruI/NiOlBxkXzlNMEui
         xvTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796132054; x=1796736854;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gb+GlhsqgT0L95+7y93unAx9DaB8iQ3xxO8JErluKpc=;
        b=uFAHEW389UA5270nyhcC1nCzDwX7xEQ03OQU9smp+r0tB19iDwrdVbQl8ZXw1s/k/7
         YL1Gsg590qTOZrodPPYgA2w5pla/AOJmPDylQkPvmNcUHhVFiV+x14ahMse13qXWMBl/
         WEJT7WusDQu/NnFbSUHCXCXij4nD+jZuAOTKC4H0dAPYchDcDWX2/zxsgDL/5DXoCtu+
         FZvoSfVCLXei9mY9zAMDmZSsMKHmNWjXVoyoRXXDTYQDJ+L54BE3pBx0UNfLFFPTMJ/0
         8lzvwuD8Ac8V7mdX4FtUw5sym1gdQeLLEruA/KuDNHjBI/cY/zxnShPFsD/w9c4OS5mc
         f6CA==
X-Forwarded-Encrypted: i=1; AL+hErGQwWZNCPAGjE50cCi7YfS0o3audBoXoK2jXUiMox4vu5FFibT+0M5EnemAdoaGAp6Q975547Z1sBI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8fM5Pux3LNyCY3rSA40J5cc1V09ejBFlGUeDN50yJWtRdxqA6Z
	QwIz2AkOsb/AZUycgZj+R7B40vqKycOnOADWTDSCXHjo1O4iqYsze3Y/3BzfWeJ0pSg=
X-Gm-Gg: AZFdTZdJOt79ikcRCh7NVQ664KXJmafvOI4Fe1JREAmVVWEHuXSsoS47JGt5bmdOxfH
	Xzf4X6yyxf3MztLJDj67Vyh3LY4H3awCYC8RAmjUjP3ZIYH78ts1X0mq5NPNgFMm0SlajEBFQvy
	LM+n9AmofLIjLl3IoUp5N+K/tHg6F0lrZYl8bon5Nb0Plp6HtPKCq82ZQMuJuAGoAFJuGs8UEP1
	dEeLnLlQFiAu0+tKgrUuXWm/+LcSzxbj8WFtS5wZURttmFoSLDq/iR9nW0Sh31guN6V+TZuSn+P
	r7Ud+wzo+EONVz+S3e5Cvyal75Fkgw8t7pcQtozsCgL6T6R2mh2AVipL5DyT8G/Mn4U6XJoqEHd
	/Tvv9EH+xOKYRMsBhOFidIMY/I07h15mTrljFh0vDF1c1D0AQl9TU/srUqhfAhmYKNWMui5syfX
	bdoXcR0Nq9i2Nd5Fz1gfXkBaHE+uizabCO0hNMktG4yfRFYsEEVSEAo6ykcqj3T+a5hnua/8Fqo
	30tmqK70ifmscFUOYCLzUPzv+D+BtxJqT/pfBbgR15kXg6u8PyapR4mLqRk3uiwG51jSxNxxZg9
	bwPTIQ==
X-Received: by 2002:a05:6214:8616:b0:921:1ac1:34e4 with SMTP id 6a1803df08f44-92134aefa1amr694628096d6.27.1796132053820;
        Tue, 01 Dec 2026 05:34:13 -0800 (PST)
Received: from ziepe.ca ([142.177.118.84])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921349f8c34sm325769616d6.32.2026.12.01.05.34.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:34:13 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xYNzo-00000000ogh-3PxO;
	Tue, 01 Dec 2026 09:34:12 -0400
Date: Tue, 1 Dec 2026 09:34:12 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Alexey Kardashevskiy <aik@amd.com>
Cc: "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>,
	linux-coco@lists.linux.dev, Dan Williams <djbw@kernel.org>,
	Leon Romanovsky <leon@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Jonathan Cameron <jonathan.cameron@huawei.com>,
	Xu Yilun <yilun.xu@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Steven Price <steven.price@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Lukas Wunner <lukas@wunner.de>, Ashish Kalra <ashish.kalra@amd.com>,
	Tom Lendacky <thomas.lendacky@amd.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	driver-core@lists.linux.dev, linux-pci@vger.kernel.org,
	kvm@vger.kernel.org, patches@lists.linux.dev
Subject: Re: [PATCH v1 02/10] coco: tsm: Register the TSM class before device
 drivers
Message-ID: <20261201133412.GF1856591@ziepe.ca>
References: <20261123083337.2731019-1-aneesh.kumar@kernel.org>
 <20261123083337.2731019-3-aneesh.kumar@kernel.org>
 <20261123152903.GG179082@ziepe.ca>
 <9f92f7ed-5198-45aa-9cef-515ccbf98398@amd.com>
 <20261124170754.GB114530@ziepe.ca>
 <17ee3598-9cc3-45d8-b068-31fafa06268a@amd.com>
 <20261125141722.GB246011@ziepe.ca>
 <976a20b1-9e40-4cff-ba70-5c58c98a340d@amd.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <976a20b1-9e40-4cff-ba70-5c58c98a340d@amd.com>

On Tue, Dec 01, 2026 at 12:45:37PM +1100, Alexey Kardashevskiy wrote:

> PCI_TSM is built in (drivers/pci/tsm.c) and is using the
> drivers/virt/coco/tsm-core.c's exports (in C terms, these are not
> even EXPORT_SYMBOL_GPL) - tsm_get, tsm_trylock_registration.

Yuk. I think this will need a look too :(

Jason
