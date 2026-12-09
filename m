Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821228;
	b=xK3mxfLzZhweDzRo3erwQdrynDJfEy1DYc3Bw3PS4zDUpCy3kLugja6J5JRdwZbbLeBI
	 8IE4wkV2nIFTd8F0j0jcW/G0k6aRlJBVzgkx420kANkbNDx36y/6Lu4bFPccdOJSypGw9
	 Mx8OZO1D3tczYn2Bvp4Rt4UDmXQ23J8ENn19Sa8MybqHNCCgJ9QKRazOJ/7mQtgafjPvG
	 8lQsqsqPpc9B9u/26Au9Yi+Gvb2IxAaWK6ySJXwjbdbET4Ifffnm76ShiFm1v+/LWOTgz
	 BaWZhma4oM8N5n0MxpNXGQpXrXvsUVXmy88u0RQhhhbHWHu4FYZJkv2guY7FTkz29jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821228;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=tp2RjHFncoxeaBPV8pA4QHHRMRYK8kT5VB3/advIrb4=;
	b=FDalyxtYmH4/M7Nx2Uay1VzdwvaAJMajb/L6oldJGzaSDcLd7+/RFAqFFFXlQd9+OYd3
	 P6HlKiyJgsQGi597afcuI6RQJHm8pmmecnYvwE3Vr0K6TmcjP1JBP8Rv5UuwLznqc+bH2
	 NSLJtF11CRVKcyJuF5z5SwPVAofjfZfiYpVwXefLKD/nXqSKbOaAt0YokobYdOFD+0jqk
	 zzLkfzDM3imUtAysneZn7oMn2l7ju9gbX9bqyPijEOxTvZigu0JWc9EoG6C3wm3QFKcJN
	 dYeDaV/9sfWJVsEU4TnwW7e4NGMib7U/RRSB1+U7t10eNmKmV9qImfXSZ0P2d+vvFWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=h3bzAwvN;
	arc=none smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B63BE606A33F
	for <linux-pci@vger.kernel.org>; Wed,  9 Dec 2026 13:00:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B63BE606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=h3bzAwvN
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-5430f70c827so7458971cf.2
        for <linux-pci@vger.kernel.org>; Wed, 09 Dec 2026 05:00:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796821226; x=1797426026; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tp2RjHFncoxeaBPV8pA4QHHRMRYK8kT5VB3/advIrb4=;
        b=h3bzAwvNkOMFxHmn2qYevZCr/xvj9le+pggzFl7HujGBoZ1dMJsj5ExyKMyKyVDHxQ
         mACKZPhtuP1SXfDqUUVQTCWPYpa4Y1uhqyzHdLRvwwkji3rfjVIPfJMyvOhL6TXEvOVk
         d2QQBqt0A64omkMG//YV5KkaU7xLwPO1LuqndG1QmVg53XRO55iDRKvfhCyBfiChCW/b
         uMkvwnl4j0M9kiEzhhRomT8tbAvwdRbczxJbwDFgDajAp5k+s8T4FhR+t61MqaJMviU8
         vgLfYWrNRDW/t9YgaRpvrs2W9hf8sOk5KsndGDKwxJUbmf/FqGK35jJdqvlFpAEUJyA6
         W1hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796821226; x=1797426026;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tp2RjHFncoxeaBPV8pA4QHHRMRYK8kT5VB3/advIrb4=;
        b=0Nh+6lWKdCeTyUTHERG+Zy44VBErE7ApSiT5H0ndrhisEXmsYIxJC/ORSujJI5vR5Z
         d7tKW/yL5A4YmtkJrqm/gY9SzpP7YWiKAp+Ai2puLPnzG5ucPC9HgfIv+I1bJJGTk6GR
         tBedTmZd5jsgZ2JIN1wtZSHdcXOBDG5WKaePGsfUvGOpi/8JSfgkfIqGNduYP3OQrTua
         JTr7dIdGY1O+bFkuayMR/Da0kwgFkGCjeJlaNpn37ZqC7PW5BMr6hCfTo9t8OacyUwVT
         BCZbVWgRLJbkS8P3SWsj1Lemdic3koeEgBx+fEuANF+diNqAfxSvMg+MuMeteLfbKI2r
         UPGA==
X-Forwarded-Encrypted: i=1; AL+hErGUQv493EYFTmcPBX2oRlytG//erGiNODwDkzdECkstbppLk/Xm3nigBIuj5HvIMXOnO59PGtSyH8M=@vger.kernel.org
X-Gm-Message-State: AB4q+uFCk8YSarWddtezfXwULfv18YtnTWGxHMJMRnEsxqpT5dciSQVs
	qRO4y7EwRm+Lwil7Ah2lx8SdIVNdihM8mu5t5jc+cZizK+l6cT2EJV/+0EQQqoRCb0A=
X-Gm-Gg: AZFdTZfegyLtscZJNcM3TVmS5+1nVyb+5LCQyIxVEtOaHIWOGb6eSyYJN4GBfbsAl+u
	9SIWInNHfpd4++IkWdo9gK0sSy9aAfa8us7oE+2JRup9dBEmY0XQDilxbTOEAEaJvtUNOjqLNn3
	254J4wdNHLLZfAJru9k7+/uE+Dpd0M8IcvjbyKIRwNhA58C0EovLyoczhxGbOKPrEQ7KKOzL4yC
	gOLaXPP6slr1+JNnx4nh9rUtxrtG6Ndy0wnfsSHaSDvz4Tr4aT6PIwkjs44q3pp1uE21dH+ZHHA
	dq5LgYWAcp1SNk+Wc1zYNPFBSeX9Rqi53bia++LSC1R9kUEtkwlVWd3RVxvWcz0iBuapyFlvNnI
	PVxo/8m/6kZ5b0KaJdUXUKNxT00yXbPmROhPxbAlr9TioZR4jgt5wrPlmnELt9RCz4hKz/RQEVH
	FHSe5NULsddpeM+vgLtyug9PLknhB6Eqanu/bL9ZqNdZfAkUbF/CgEffVuT3lXOshfVLTLNKYhx
	Qs9vdq/XT621Hoie7/wyd+QQWYqXcbmD5WCV9bWhD/lVNubEcYkSWRxgZVBYXnbc/6sbILrVbTS
	pbEU59vRxQIdkP7uJzvzpDt5hGDi4ajHqjivMFK3fYY6OYiSjsv1p/Z7SDUEWaqwlq63bw==
X-Received: by 2002:a05:622a:1f0e:b0:55d:36a7:81c2 with SMTP id d75a77b69052e-55e7d8cac11mr41223371cf.5.1796821226447;
        Wed, 09 Dec 2026 05:00:26 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e7c469b40sm20824201cf.18.2026.12.09.05.00.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:00:25 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xbHHV-00000006qeA-0A7J;
	Wed, 09 Dec 2026 09:00:25 -0400
Date: Wed, 9 Dec 2026 09:00:25 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Alexey Kardashevskiy <aik@amd.com>
Cc: "Reshetova, Elena" <elena.reshetova@intel.com>,
	"Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	"linux-coco@lists.linux.dev" <linux-coco@lists.linux.dev>,
	Dan Williams <djbw@kernel.org>, Leon Romanovsky <leon@kernel.org>,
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
	"driver-core@lists.linux.dev" <driver-core@lists.linux.dev>,
	"linux-pci@vger.kernel.org" <linux-pci@vger.kernel.org>,
	"kvm@vger.kernel.org" <kvm@vger.kernel.org>,
	"patches@lists.linux.dev" <patches@lists.linux.dev>
Subject: Re: [PATCH v1 08/10] PCI/TSM: Add sysfs lock and unlock for
 guest-assigned devices
Message-ID: <20261209130025.GB1074888@ziepe.ca>
References: <20261123083337.2731019-9-aneesh.kumar@kernel.org>
 <20261123152738.GF179082@ziepe.ca>
 <yq5ao6bd9tb5.fsf@kernel.org>
 <DS4PPFA84FA90FCA130DC05201B99F39CE9E74E2@DS4PPFA84FA90FC.namprd11.prod.outlook.com>
 <20261201133245.GE1856591@ziepe.ca>
 <0a5cd563-bcc3-49df-aca5-9f0765990a45@amd.com>
 <20261207135024.GN1074888@ziepe.ca>
 <fb363146-6261-4c1c-86cc-37cc41e209df@amd.com>
 <20261208133412.GV1074888@ziepe.ca>
 <8ee00526-4c45-40aa-9b36-c3282d4bcc6d@amd.com>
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
In-Reply-To: <8ee00526-4c45-40aa-9b36-c3282d4bcc6d@amd.com>

On Wed, Dec 09, 2026 at 11:35:18AM +1100, Alexey Kardashevskiy wrote:
> > It is not multiple devices, nor is it locking "in flight" it is you
> > cannot disturb the VM's context from the host.
> > 
> > The host cannot fetch measurements while a VM is running if that fetch
> > will cause the VM state to be mutated. Very simple statement.
> 
> I get the statement. And the state is "digests". What I miss is how
> the host can mutate the state to corrupt the guest. I am missing
> some assumptions here or I badly misunderstand the specs.

Guest triggers a collection
Host triggers a collection
Guest read digests

Guest finds digest == host collection, fails. Guest is now corrupted
and may panic because it looks like the hypervisor is attacking it.

> The guest's TIO_MSG_TDI_INFO goes via the host anyway, the host sees
> the guest's nonce. The host sees the nonce from the guest and
> figures out that it is not the nonce which it used for the last
> measurements fetch (for another guest or for itself) from the PF via
> the PSP. So the host fetches the measurements again, with the guest
> nonce, this operation updates the digests in the PSP and the
> TIO_MSG_TDI_INFO response.

No way, the device is free to change its measurements on every fetch,
you can't guarentee the digests will match like this.

You must block host measurements once the guest can view the digests,
or provide an API for the host to do a collection without updating the
digests.

Jason
