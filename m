Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796744413;
	b=iQtaWHGTe5NRka0L0V58c3ydND7BY6ukyYBX1nNYWU0bPHCxsFzW8UfieHkI1K1JSXH4
	 2yCS50PU5Bgmft3tVFvLXVipb2NyPabJb7DsAh0/QTD3czNBHG62vbz8PLTlX/yLloiLu
	 fIwVozMEeL+AUr8oKW9FdXtIhWIxnKpFWvIcWf6093eo0cSIZdJPc9OxoGdzNqrFOtevQ
	 U+wEqTABjqRjl9oSBMlwdicVsMq4kPPCD/S6M4hu73Vd2zCEEhoLdeRmwvvrochWMzvhD
	 Jjjw3rduIGeOI5WCBesfUYgaZvH+OSWluF+i+yPPQYsJVGH5iN1QQGRGAqc1ZTZg93w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744413;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=1Ar2hAYt+foQdNqwQpQhmnB1N6uAN+3ykRnRI0qLoDk=;
	b=LxHZcC3TcJa+KcwLg6L6YCKmZbCe1sA+Oq32shqi3Je4d4S8MCvLywqG1a/EzvTd4zgL
	 +AKcyQQ++oCB/tZgCk/b+1tyJ3/9McffNEjjo2SuFYa+NAJbvfLelmSBP+znQqyDjWqHA
	 fhq0vcohb0QGGSqHlk7gPvcwHVIcSVMh/WOhUXjb7YYH/a7cNEkuIQBLTfojKuxJgPglh
	 Wb8O7dhkHVB6+7u/xo98k5E+01q+qAikss3xx5HQ45q+WCoc/gAmLWLOriga8ZEJX7D3g
	 D0iDwOPKcZMalSBKKpT/lnXq3ZiQREA4MZrJFQ1rl7RHlCJWfZo4dIzda4h6ImBz+hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=f2JSaT1i;
	arc=none smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45F66606A333
	for <linux-pci@vger.kernel.org>; Tue,  8 Dec 2026 15:40:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45F66606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=f2JSaT1i
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-55ade1de0b4so48477341cf.3
        for <linux-pci@vger.kernel.org>; Tue, 08 Dec 2026 07:40:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796744412; x=1797349212; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1Ar2hAYt+foQdNqwQpQhmnB1N6uAN+3ykRnRI0qLoDk=;
        b=f2JSaT1iK44/OQmYENnUPRIvXCcYkgdmxXXvxLAmocqkcMGFDXRFL0dDf+BVFfeB8u
         as9XkhGVhPOtRLOqbF+Rqvv0urAhJCHz5qoBWWV4VyrDurky73nXHJx1TNA9hceGM7Io
         /+ge0tq7U/ym+rqwAMFPSadFpotdzrLb4vcTS5TDXwWtwUfRWxF/5u1B3jZvj0Xdg1Yo
         ZefjYNtdOuOVD/fWSviKLvZVCo8SHR0CVVAZrANgNWsHJoROcIJ0ea0MLEp9Bvgmw/JD
         wAs622wzvLZRbeyk14Q6Pt9fA+h9tdAecCvlrITmIVJIkJrGZo/BWkyier4xXy0+8HS6
         AnzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796744412; x=1797349212;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1Ar2hAYt+foQdNqwQpQhmnB1N6uAN+3ykRnRI0qLoDk=;
        b=pd9mjJlpud2kbG362jVR7ufhKTuYg/2/dA9+gdEoTq7dksR/qP9QIcXeOaqogROFl2
         RgDbB4IW3m1zjfbC2lvG/JdkoydqOyIwECG3dynA8YDRMAcBDLKSRDVmnhcnxi3N9Tk6
         kq5khgtb5wyRG4yaGbEL2ElES6Lf933dIPN9Q5XLZRFlsrkVeCWyAaRCItNhCU619lwj
         K5DWTtBmVD25SyP3OGJaoWTvh0vlNBNPjW38nWBs0H5govmtLhfkyoTqDCYkKhEfADp8
         UHbDXHFEaRpuH6r6d5nbdwbdntgHRr473rdWo8PVIBUwTCktza4+KfURy2Hma4q/sEGv
         hTrA==
X-Forwarded-Encrypted: i=1; AL+hErH6Q0+tV2CzWp1o5xEkzNEG9cQLcuFSqU3ayCtdrEHrI9bYuFEknxCNScpOftWkIlsLMgWYX48wiTU=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Mib0NnVmWyNPdGkTXvNUq8SgraEqsbZezHpsiwUlBiahjNwdK
	JckTCxDp75Yr1yucrJIu7tbNNr7tRY4T1OdrxiErnYh2gTlnb5XCgP+72BHj0NyfsQU=
X-Gm-Gg: AZFdTZcVOT19ERh0iNUGhcOId5gDWm7/D07c2XK1zF2Od+Q11XfgyFFQID08tKHMLp/
	MLtaPDGSVE4BXpsPvVfZrnvEawlxfFjLfFYtIRdGPF0azimels5FtYD5qk0/+973ncTBYNGD7Pq
	hqOQnQS7/7AHZ+GmpZ0gWsQstQFWsiU0E//w8vLTB7Po9rEp+VQNBxpAUwCJaRCnq5aSA5xDoiU
	noRRmU9Km9R1kz7Q7sArTgScis4SdyOIU4Kb0KcMfIOPiKvXLqx2YeGVmBdfBuCGki65eRms3TO
	Dj2etFslv+vQClQ8jkWCfHj6xRQIw6zaDA3awDECwslRM3GzwJaS/LKXTXhHAAdLnplalzfb00/
	oO397j3PkCkMI5E7pOBOFkoCROH265NsYRYdvhjsCG+pQJ4UNqGwhxzkoaNj1eypBaQPE5Fk80Y
	ut9uxgAr63/LBOto1mItxzrQmsc7AqLFeWmjkEqLM09mwZbmdCZX8bTHH4Od0OGFP3HNznh0vnG
	LpUF2cej/b2pAcngOkr7XMeCpzyoqq7Kl82XEnZHEJUWXkI2oF6KK7iDmyKoOCcC15E3E/V3P+z
	zTnqth3z19bCm7wDDl7UzbdsK03H6rtEUCkOvwryt1DehTiF4PxEfceR5iHAyloqQ7Lo6BJHSlv
	la+dn5wiz
X-Received: by 2002:a05:622a:2506:b0:536:65fb:fff5 with SMTP id d75a77b69052e-55e38da0144mr191589291cf.60.1796744412284;
        Tue, 08 Dec 2026 07:40:12 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e36649c3csm117285241cf.14.2026.12.08.07.40.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:40:11 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xaxIY-00000003wrN-2PzF;
	Tue, 08 Dec 2026 11:40:10 -0400
Date: Tue, 8 Dec 2026 11:40:10 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: "Reshetova, Elena" <elena.reshetova@intel.com>
Cc: Alexey Kardashevskiy <aik@amd.com>,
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
Message-ID: <20261208154010.GY1074888@ziepe.ca>
References: <yq5ao6bd9tb5.fsf@kernel.org>
 <DS4PPFA84FA90FCA130DC05201B99F39CE9E74E2@DS4PPFA84FA90FC.namprd11.prod.outlook.com>
 <20261201133245.GE1856591@ziepe.ca>
 <0a5cd563-bcc3-49df-aca5-9f0765990a45@amd.com>
 <20261207135024.GN1074888@ziepe.ca>
 <IA0PR11MB8302F3D11CD443B517AD8A4EE7562@IA0PR11MB8302.namprd11.prod.outlook.com>
 <20261208134037.GW1074888@ziepe.ca>
 <IA0PR11MB8302692E1DBE7F9A92462622E7562@IA0PR11MB8302.namprd11.prod.outlook.com>
 <20261208141330.GX1074888@ziepe.ca>
 <IA0PR11MB83027C97E2AC18BCE0201BD1E7562@IA0PR11MB8302.namprd11.prod.outlook.com>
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
In-Reply-To: <IA0PR11MB83027C97E2AC18BCE0201BD1E7562@IA0PR11MB8302.namprd11.prod.outlook.com>

On Tue, Dec 08, 2026 at 03:14:43PM +0000, Reshetova, Elena wrote:

> Guest can indicate to TSM directly when it requests a measurement
> collection, i.e. for example by inputting a nonce per TDI, aka
> TDG.TDI.WR.
> 
> Again, I think we are in agreement on what should happen and what
> properties it should have. I just dont want to rely on host/KVM to
> orchestrate this and complicate that part of code.

I'm not really understanding this flow.

At the end of the day the host needs *two* different ways to trigger
collection.

The nonce isn't really the important part, the nonce is fine to flow
through the host.

Jason
