Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828314;
	b=BrrULJ+2jOINfwcejAIQxlrxWG9Ug/vykzx4rXGv3FVVKZvt0I5SIAVfT2Y5YLLW+Dd2
	 T/PTK+xMbOWtFbL9t8ukiH2Lm2w1O+aOOFp4QC0h1yPt8TWNaPRbSVb4/MXi8U83oLt+h
	 qfV2Im27vfwQ60p2Ccg9pXzs06wSypYyhZBZpvxr1i+WKgkwE9gvML3QwzX7rnSDgrSD8
	 AwQqjMwqErK2dHbFdtKYVEhQTsxiYGDKJGi/qva7dWZTHc/8TepnVTid17QVyyxn46AvQ
	 x+L8/8LS4xQpPYjbk0d3dr4lZ5v/mc8xp8RFwFDGfZBpoMP6xm0UylXG1ni9eVTvB6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828314;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=HyqPFwc4IyArcClY6B0RvuBT8BqueGxSomdofZOzs88=;
	b=TWgfnYFcadFm0lxvNe83AhS087UuknCvVQlU8p99S4KyheCi5Gkk9k5LBsc3V60/4Bto
	 YyXoQIWmDwncODoAmNTpfziY7hneWBXHD4r5waeurh0rel+fnQdDHNZtAg8KsHBpcj3ay
	 14HG/ogEIouFLUPmyFbM8/v82fAVGksTHPD/nrYTEsjiflXUsjMWdsgc7jxX1GX2WpOUY
	 O9O1ocwZBW75IxCjaZOZdfpFXDFBsJvvLyw+T7BvLQoBuUBDQ44WJuDrwOuxQuEu6dIug
	 LKXLBCDANhYkWVXK/FyvTrGIqS6EZ8FOUjVyRZn3PW6risvorxzXEMA+pu2a1cOo75w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=QnVCEbIO;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11DAC606A336
	for <linux-pci@vger.kernel.org>; Wed,  9 Dec 2026 14:58:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11DAC606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=QnVCEbIO
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-94961bfe1a0so75913685a.3
        for <linux-pci@vger.kernel.org>; Wed, 09 Dec 2026 06:58:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796828313; x=1797433113; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HyqPFwc4IyArcClY6B0RvuBT8BqueGxSomdofZOzs88=;
        b=QnVCEbIOWbSq5rbPLavOVUh+5j8zWjIYwiHQoXeDcsirmS9rJ1xTEFlctX2ibpUbRd
         KmxAftBiSZXfTvDIQKm4zhV0jX0z4vvq6OfbwTzht1s1eUyAA4OO4vIdKDoUYw5vZNrH
         b+yqqPlPCfQ+vnw2dwFdHTQSiIHtbvB4vXdTiI6mPqksQRFAUZQQeYir1dCtbXWw5PgK
         6v30sChq5skQFaHSFy2pe3258qGeSF7K1MxkNmlTI6dc81IaPOXHpGVYn9mHr5ltRqLn
         1Z0k30ZmqRoDRmLAdl22UzvQML0q1cPh1nOTczAj1sJCOuZaTHujPjbLLpdn8eToNVic
         Kg9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796828313; x=1797433113;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HyqPFwc4IyArcClY6B0RvuBT8BqueGxSomdofZOzs88=;
        b=nK1xXr94i9v3Rz1Sm8x8H59541YXFc6Rl3NbOQ17IptPm0ql8LLVHr0YAPC1pGS+tf
         UnBV7e0gF4FGcSJaJXFj1iTFP+VVqgl1yVta81xkAiGDOtwa/EUS0MSBXbjYIKzBK6NM
         vk30GygBj5jy8nwLYD2Fb5tr8ysadVtXOk7J57yBirzLLvh/P8G9BNc7q81ZB779+WdW
         rlAUujy9Ku2prZ2+k9P54etvEKbHlaxl0GbEvmrJ1exGsmFL2omLv0D3ZYDw+PRHCL4Q
         4MeYJO538a/TMud0LbEkQTSjJOc9lebkr+W1SKJ85s3fKfdXxC5ZisP/zPZYEzwvB1/p
         gLLQ==
X-Forwarded-Encrypted: i=1; AL+hErH1c/Dlgabcip6J7H0hi4wPEsZGtDdXYlRY25a4uA5dIUcRYwHBhD71UCqYUhI52E38Ot+LlS14Xrk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/o69JQCZQIn874z7lW9meDJlup6roMJrPuuV5fHekU4OxdLlFD
	uqJbZG2tvQvz1CVbOAs1xzVoc6rEKfGxeFJzSjBNHosfBCFDyLp5D2akClTbwZllLyw=
X-Gm-Gg: AZFdTZdTfO1rIaVrfOGomZgYcHL24skt+njdBTpedeHAvOrgJwlnbsiH7B3lK3uh8sg
	OzQwipOyjNllW30lR9rBQCPZ4GoCrQezT9VbL9VdISppk8R6+LL1XkLhroVYJ6yS5RWL7FqmdiT
	PzcMNdoY62AihSz2agS7xPTN5IOxMXmiMqqttMGN5sFpRdzMdWzaOSXyAhaDpaPZVyx56CPlHMB
	Lj/5JALDJsBi+YmvuDv/UwrIougyAnUyXJbYpUXJpEK0uFIc4DfJcOA3ZexyRI9KeTudeOES5aD
	yfkwBgLMfOQTMP6AqvzvqmHc97tgHE8z21d3UP54alZWPvJFwzSIDr6+jjrcMbdSDrEc7EPstGB
	IiqhJ5woooRUnxzHOePG5QYVY141GFOGif5AXV3hfNh9CEhEXVnASy63JdPwP//lqJvdNp4qUU2
	Q3OuKpCtoD9gBRrx1gpv6fLpSA5/cv/1XOAcI9jLxOnpq6wDW2VUzJSi4YHThEGTWYLXNicHV/x
	K2ZoysPYz2I1IZbWq+YuWwdG95napHdyLe+ZWaxqh0TU6KAgDKdN5gqTEngSmscLIHGkSaR+PJt
	ZmDGSWBI/TpA846aGOmuzx1g4bVXUgRNZr/8JrvCGuT9WVUvolCdgozBWi36MMXrvX9OBoP15Be
	B5qchF8eJ5bGWTtHDW8tFGQ25q7RCUg==
X-Received: by 2002:a05:620a:2950:b0:939:2d77:d6a8 with SMTP id af79cd13be357-94ac2f0dbc2mr491639185a.34.1796828312805;
        Wed, 09 Dec 2026 06:58:32 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac4472c79sm196551385a.35.2026.12.09.06.58.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:58:32 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xbJ7n-000000077Vf-278w;
	Wed, 09 Dec 2026 10:58:31 -0400
Date: Wed, 9 Dec 2026 10:58:31 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: "Tian, Kevin" <kevin.tian@intel.com>
Cc: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	"linux-coco@lists.linux.dev" <linux-coco@lists.linux.dev>,
	Alex Williamson <alex@shazbot.org>,
	Alexey Kardashevskiy <aik@amd.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Jacob Pan <jacob.pan@linux.microsoft.com>,
	Joerg Roedel <joro@8bytes.org>, Jonathan Cameron <jic23@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Krishna Reddy <vdumpa@nvidia.com>, Lukas Wunner <lukas@wunner.de>,
	Nicolin Chen <nicolinc@nvidia.com>,
	Robin Murphy <robin.murphy@arm.com>,
	Samuel Ortiz <sameo@rivosinc.com>,
	Shameer Kolothum <shameerali.kolothum.thodi@huawei.com>,
	Steven Price <steven.price@arm.com>,
	Suravee Suthikulpanit <suravee.suthikulpanit@amd.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Thierry Reding <thierry.reding@kernel.org>,
	Vasant Hegde <vasant.hegde@amd.com>, Will Deacon <will@kernel.org>,
	Xu Yilun <yilun.xu@linux.intel.com>,
	Ashish Kalra <ashish.kalra@amd.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Jonathan Cameron <jonathan.cameron@huawei.com>,
	Tom Lendacky <thomas.lendacky@amd.com>,
	"kvm@vger.kernel.org" <kvm@vger.kernel.org>,
	"iommu@lists.linux.dev" <iommu@lists.linux.dev>,
	"linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>,
	"linux-pci@vger.kernel.org" <linux-pci@vger.kernel.org>,
	"linux-tegra@vger.kernel.org" <linux-tegra@vger.kernel.org>,
	"patches@lists.linux.dev" <patches@lists.linux.dev>,
	Lu Baolu <baolu.lu@linux.intel.com>
Subject: Re: [PATCH v10 08/18] iommufd: Add a vDEVICE operation ioctl
 framework
Message-ID: <20261209145831.GE1074888@ziepe.ca>
References: <20261125081121.379481-9-aneesh.kumar@kernel.org>
 <SA2PR11MB4844600B28BE9E496F1AE3038C4B2@SA2PR11MB4844.namprd11.prod.outlook.com>
 <yq5a1p7y4w3k.fsf@kernel.org>
 <CO1PR11MB48352BF9E5D80789C08B345F8C4B2@CO1PR11MB4835.namprd11.prod.outlook.com>
 <20261203160113.GF1074888@ziepe.ca>
 <CO1PR11MB483538DA67A1F219CE2024508C4A2@CO1PR11MB4835.namprd11.prod.outlook.com>
 <20261204180444.GK1074888@ziepe.ca>
 <CO1PR11MB4835DF264E9146331CC14A738C572@CO1PR11MB4835.namprd11.prod.outlook.com>
 <20261208010423.GS1074888@ziepe.ca>
 <CO1PR11MB483522F605052D97829C26E98C552@CO1PR11MB4835.namprd11.prod.outlook.com>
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
In-Reply-To: <CO1PR11MB483522F605052D97829C26E98C552@CO1PR11MB4835.namprd11.prod.outlook.com>

On Wed, Dec 09, 2026 at 05:21:12AM +0000, Tian, Kevin wrote:

> oh this is about the host side. I wonder whether host pci core etc. should
> be aware of the LOCKED state to prevent inadvertent (not buggy) changes
> to any locked state as such attempt will move the device to ERROR. there
> are so many locked PCI config fields which may be touched in various
> places. I'm not sure it's reliable to rely on the admin to remember not
> doing any operation involving those paths. Having the core to reject
> such attempts would be more failsafe.

Yeah, maybe it would be a nice to have.

I'm not entirely sure how the host will track the locked/run/error
state yet either so we have to see

Jason
