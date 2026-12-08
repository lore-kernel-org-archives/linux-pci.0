Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796736855;
	b=q+RVmU4YXkkA6DfjyM6NPsIwr8TclISx727kJA3X5t0aayM8/7X0smMuOv1WYxG/ZYSU
	 oZZXT8jbJTfGo+fv7N9J05qzSL1hJxCpXZvbBqmEZ3wK/nXabdwU+ODwndaBM6/fb3pmc
	 LUORowuLSAnfUEBc8qELsjk1lg5hvVuBmTDFdvmKlQi5qGxZrrh+upa4wty6e0KKg5wqa
	 dZjZHhM49gtfmFcfN/xE9LrSVpTjUpU7U264wq1UIflG7dQuiybYz9JsqtFUYTm3g+eC+
	 UHI8PHXatSqbb8RzspkR6/28BEcISTntE00o5mle03rnRjVthBW+73cWnBTyvcDKVXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796736855;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=zzPfgDW2oKCvxadz9uFRis1RI/cO6k8gnUJekmOLFJI=;
	b=NmyweDzJV0OWHuEFnu2H4KXPO4eu0fGVUPicmYglVP6FcMqc9lZ0MQ9espQymQ10X+zO
	 k/aKICW83PvznktbsjjRbbjE/FfxCHMUZexgMkGKoixOecZE4G67bGLjQUAtrVxrjIsns
	 HZD7R9Y0Uw/tbHJw5rgdixl6dryCQNpoQKsGGvHfVVKWioGeJvjzSpqXcT8hepX0JgseW
	 HkfsQ8SVXs3/57NvGPZuqzJ2YP6zbN+7qgGQwZrzI1ePsDLVQsyH7wNceJQLVMI0F1W8a
	 p3DsI+YYBcFUhsKN86Q4arHHaVUxR/nwJu+gUV8GKU9o6AOXjAuL+fdk9X6vceCyqMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=pLUQnt0l;
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2DB8606A330
	for <linux-pci@vger.kernel.org>; Tue,  8 Dec 2026 13:34:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2DB8606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=pLUQnt0l
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-93f2f2edb19so440291485a.0
        for <linux-pci@vger.kernel.org>; Tue, 08 Dec 2026 05:34:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796736854; x=1797341654; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zzPfgDW2oKCvxadz9uFRis1RI/cO6k8gnUJekmOLFJI=;
        b=pLUQnt0lIs26UAXqHv3b36hLcC8no6FH/2Lh0c0MR1nCG81nMKH20QptGDiIsxbJT9
         ZMJCcJYE/HG7CX+sQ6YRAyThvhRODs7o6h+VOycgPPwLxylcSZLZc+pCB2CTzf8Allun
         qV6KtlGdguP6Yo9gn7LMdv/Zg/50sgyqPwd3cNjkcPcZq7Wzlsf585Fv/Ahtn27pNrx8
         ffzYce/7/wocq/rYHrsoTgp/Vx5hD0SEt/zKfLmEnekxak1WUUL8HfXLb+eNlbeUc110
         w2LMCCH4tNic3+Q+fYIH9iHnaN+eIEiMUzNEdWPQ4qZX98FTMM/m8TLg6DDAO/srpjNh
         ZMTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796736854; x=1797341654;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zzPfgDW2oKCvxadz9uFRis1RI/cO6k8gnUJekmOLFJI=;
        b=tLhy3HRyzvnFuCo7RZaNa4q9T6fb5m0ENJNhFBLi76HIqo52CoPeFAigF4GhgNxDsh
         jfja0LPoBoGCn3AUa5OXlZjuuISJF5brqmqg8RXwxuFuuBxBeHw/TMuzqMNW5sToN3qS
         uszClzoB0H6aQhlRdXe9GK0mnGtnz2+L3KjcDPAKdDRx3abJN+YVt/ntl1lnR3LgPmy2
         IMFf/XAvuunFEAarG5Ipv/UpQmI9SJ1mmmrOaVv7Fs+VGSd2VHUyQy92/PMiyd8+Iosz
         eLhtvHyotjpqnd3ZhgTlPlYNTEFbhjs0cdq34xt7cbnBcR5l+NnLxWV+wH6jxgq3RPd1
         mcgA==
X-Forwarded-Encrypted: i=1; AL+hErE2NrF/5L2cNIjZsGeqnuRwyMbTcVRa/kE/4jL36+kA4k04ui0skQXWsCCB6c8oUV5ERDijCQGHYto=@vger.kernel.org
X-Gm-Message-State: APuU4Z8d+xpgK2yAlglFk4oqFzYbPi6LZEJiBJwF+iNRwE3UzKTB4vC0
	txvtUKquKYIlkm1lRQxOhbSVzQ55cpH66YK7GR+pfdHyvBBAjwTPGDqgqW5QmJCQltw=
X-Gm-Gg: AZFdTZcyG6/UqLL3/uoc7exHe+IyFD0vJcys1y6oAJB0vVm7QiuFEjBG50VmDMZwEYk
	X42qnmCBjHL09b/WC4t8gu7n/hg2xM9yHUw/dGbHNjAQSZTGfwp4enBJucKR/i2CxDgUlp1RIgb
	0wVB1ysGlQvOz5h2Kit+XiIEh42XO2tsREZt7XNrKpM1bmAlwYdrXy/Tp74jJgfds5PnabUXYZE
	KWVS83Lc2s4lTQuIBzIMuD450+y1yTrDf/XlVGxfspzmHb6KMMXxoseKAsPE9uQAPLyx104/cpP
	6Bpw/hOLD+8ruqWYQ5qgPu2Pe9uqYRKmcU3VTZUj0SPO7SBEf8v2YHnlnUZFksCjp+cTdClBbkr
	bu/KrUvvzrWamaNQJh37vwrYmOPsH4RnBFcYmpjXxroP/eGTvHyflwvmfJQ4ByJexWjYZnTG5qR
	qUY2v/nwp7m5B/R2uwDwHC14dJtXJFuvVrosI2/0xsBOxNWQ2oN+ePLipnNZtSWv2xs7gt+EIFT
	wMohlwU9c3sv33NSJ2F5XvJHZhsd/XatyaxidSG0zZdxhjoHvAbzmJAH5rnwKhkuaSGZe3BqQHD
	icynzfk6EQqWYt8Wn/in9MXhM44smOz4h/snq2czzaHByb5lFJltGy1/jDSqDRgF1/hZw/HAKpb
	ngkIJLA5p
X-Received: by 2002:a05:620a:f06:b0:94a:96e:82c with SMTP id af79cd13be357-94a8267ffe7mr2137886385a.6.1796736853656;
        Tue, 08 Dec 2026 05:34:13 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f517550sm1181685585a.39.2026.12.08.05.34.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:34:13 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xavKe-00000003Pjp-2KVy;
	Tue, 08 Dec 2026 09:34:12 -0400
Date: Tue, 8 Dec 2026 09:34:12 -0400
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
Message-ID: <20261208133412.GV1074888@ziepe.ca>
References: <20261123083337.2731019-1-aneesh.kumar@kernel.org>
 <20261123083337.2731019-9-aneesh.kumar@kernel.org>
 <20261123152738.GF179082@ziepe.ca>
 <yq5ao6bd9tb5.fsf@kernel.org>
 <DS4PPFA84FA90FCA130DC05201B99F39CE9E74E2@DS4PPFA84FA90FC.namprd11.prod.outlook.com>
 <20261201133245.GE1856591@ziepe.ca>
 <0a5cd563-bcc3-49df-aca5-9f0765990a45@amd.com>
 <20261207135024.GN1074888@ziepe.ca>
 <fb363146-6261-4c1c-86cc-37cc41e209df@amd.com>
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
In-Reply-To: <fb363146-6261-4c1c-86cc-37cc41e209df@amd.com>

On Tue, Dec 08, 2026 at 01:52:02PM +1100, Alexey Kardashevskiy wrote:
> > AMD has two messages to transfer the information.
> > 
> > The decrypted 'guest to host' operation to read the interface report
> > bytes itself.
> 
> Right. Which the host handles by asking the psp for the blob.
> 
> > The encrypted TIO_MSG_TDI_INFO which carries CERTS_DIGEST,
> > MEAS_DIGEST, INTERFACE_REPORT_DIGEST
> > 
> > You cannot allow any host operation under /dev/attestationX to modify
> > the three digests in TIO_MSG_TDI_INFO. It is the exact same issue TDX
> > has.>
> > Given the guest can legally issue TIO_MSG_TDI_INFO at any time, there
> > is no locking way to fix this.
> 
> It is multiple guests talking to the PSP with their own measurements
> nonces => multiple vdevices => the HV will have to do some
> locking. And if it does so, then it can lock itself out of
> get_measurements if a guest request is in flight.

It is not multiple devices, nor is it locking "in flight" it is you
cannot disturb the VM's context from the host.

The host cannot fetch measurements while a VM is running if that fetch
will cause the VM state to be mutated. Very simple statement.

Jason
