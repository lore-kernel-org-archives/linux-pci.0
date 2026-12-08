Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796737240;
	b=iink4sgDWhbH7JunoF0gKWCEC4pVFojJcfNjpDrTALPiEMfaGjwbHcREzBmp/mFvjL83
	 TSi27TKC9k18nhpREZN7Td5ww6hwxukrnO/bTAYbTvdjjJ5nwWi9iF/sHkGImXJbe2OG8
	 rULd3xwgWFjgPkFzzRVGNiL5jWdniHxhDHmluaViJDtInkXNJKIF3xCy6oRIByRIVzqDI
	 oQSh5hoS346ocWrfylfycfFIfCPjMWTOGnSnBycL8D28r7znw/Wi2H9+cJmW2tUcgGpyZ
	 2dkVxmJyitvG6DQ3UtFx6bY8h9LOwg/NoBEzve56dsvEm1pE9ciEgssskt/GYTUDUOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737240;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=04o1BS6bQqjxS20b4X4zGNeRUmOrU+CUWvNdra8aNPI=;
	b=tA1qvzum2V+6dQXkYWTZ/bI8+pchreSeBi2T4jM34ANFEK3tAR0G49W7VcXx+zlLbRr2
	 UBUVC43D+xwu1CREDbAE6XixX2fUIV+rklDFxl4A5q0r1RiUnus9U8iTelzwKty6QK5Wz
	 alcubCIAUy0bLvui2h1N9C2ojGcXTCDJDGQU/gs2Oe9ZpFxwYV+opnJZ1HKW8J71Zw2TJ
	 Lg0vf4YHNzg2J9+xgG6pTe7xUVBQ+LY+z/W0I5Lr6baZPtzyw4x/cdURhM7ZhYMZF/qii
	 XhiQqLdpZCZ8ubFzKcVFDfmJa5OxR5kA4OyUuya/KOZnBFelhiCp5jU5H5Uy/3rXYTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=g0ObYI+B;
	arc=none smtp.remote-ip=209.85.219.45
Received: from mail-qv1-f45.google.com (mail-qv1-f45.google.com [209.85.219.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF4FD606A33B
	for <linux-pci@vger.kernel.org>; Tue,  8 Dec 2026 13:40:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF4FD606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=g0ObYI+B
Received: by mail-qv1-f45.google.com with SMTP id 6a1803df08f44-9215934a14cso49453726d6.0
        for <linux-pci@vger.kernel.org>; Tue, 08 Dec 2026 05:40:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796737239; x=1797342039; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=04o1BS6bQqjxS20b4X4zGNeRUmOrU+CUWvNdra8aNPI=;
        b=g0ObYI+B1P3O9ygVe8TI4wDo6TMANU3NF3DjsrroAVLbWrqtkMq8OZZqfOrFPyw15k
         JxKU7C78yVJW+42VortQOIWyfVoZcdkPuiatCKjO5k6nKbXvmK0PM5SAMeGbnCl/KHUX
         d9C97THN8/8tsj3p0QAcH2uA4oOFAz52eIeuA8/5HTX1lsZvBdhVw5EbkBUG5I/pgX51
         I8CCdgST+T1gF7JCr+Ay9MG0IT9I2KRA3CwHze9SGNAF8Zhh35GCZB332X6ExL6DDJvN
         cXeYbIPLWCEK/58XzhVO8C3vgnQ3Tm7L3HpCLyRQZOogqUdy5fQn3NMbCuQ24Pizr/A3
         lsOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796737239; x=1797342039;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=04o1BS6bQqjxS20b4X4zGNeRUmOrU+CUWvNdra8aNPI=;
        b=OLE+IqdhssC1tvyNmf0PDZcyr6wfiz/VKWERtNOZpnvu6JNoig3xUMCNKPRA3YuI4J
         6QcPIyiPdWtyn3SnEjculj+Tbvz7IM+ShFfmjnlkRr4FH9d59v4rWwMbAW2VaOhncPhT
         0ny5FZAAe1xGibVkWQrDCiGBbV3fmPnxANwc7sTleruaCLt8ppJO7NBMsxWx12iH45eK
         UDmDgyScZIvj/O4IqK7jHT0QRjlDjMsSA8Mp1nG5tEFiXkKHgDBAPTidwf+FDMupSEJY
         obhaO5d8UQ17da7wDTSUb57QOhIdbeJHb89qo1cNjLGvSBOnMyeOQHjrQC3bt7uAJ++f
         oaBw==
X-Forwarded-Encrypted: i=1; AL+hErHF6p2tjkvUy/3aC/GvPAtfwfdIEd0v0ye1u/YRLS9zq7DDnbIcIAQDSjvHsuUjDR4tJCJvN2GaUgY=@vger.kernel.org
X-Gm-Message-State: AB4q+uH3SKGEYLg1UhK/MwvPsZZ/dDmUO5Whki16sTUE00Z8JGcHmd16
	3bFoEDSGt4vcCOS3ZpOaNDbakzFWSc4kMo4OeHnxqF6HjAkx0S8CkNyG5r3QdGJrhGc=
X-Gm-Gg: AZFdTZfqnTNngLKRxuPfjxKDFVzxKrP5XD9TJPq6uAgyXWvfzQbyBPAKUBjdUEpRt55
	y1M+kcB0RmVjcaJJLgipouGb1+HsfDTOlVfLdUVE14bto4h2Hq5/uoJ9MobCBbqPEXoUgyV7WJW
	Sq4QmvZ05BAO18BiArETOMC2W1UqJDbUOlb31ZR5WjDFoP2k3j9HpPMjw1ZI7QfPpbwzxkziG9c
	XHtW8204OFKZJrBk2okYTbzqEXZ3Z0QFibBgT7JZLthODE+DMESvudoxGActbit06dU8+rqM+yh
	yYKm/1SnlLWOrIZ5HWLGaQFjplLOLkpaCiiteP3/Y8OeY+aCRAv0mbBGgrhdxxG7c6SMetAZp6q
	K56skaNR4F78enbuvon9+zxzK5aLMduNxSe0/kDCwGlNllt8R0Rmdc0UXykM4ZEi911lPj8S7K3
	nSX9eRkkGUnj3HmA7e7ZzVwewcjVTOoMZt8U719e7Ci00F+xKoSXSlgXnH8SZYKFpviZB7DbLbH
	D09LC5I8vTzb/2+4/EZBK66t/AvAm6LXvd67nsqiWIQ0qxN0xa81HBpwa5WqwVhGVMUi2rNO+uI
	G5XZGCu/qWDq1xEakTiUdEoTctgflWNqjipWMEiERp8KnEC7XCijZNou5ANevvRas5Jn0J0J04h
	eyQcyvj90
X-Received: by 2002:a05:6214:d02:b0:920:fd27:87df with SMTP id 6a1803df08f44-921e2686807mr209555076d6.48.1796737238742;
        Tue, 08 Dec 2026 05:40:38 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e04e28c5sm113630056d6.1.2026.12.08.05.40.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:40:38 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xavQr-00000003QYU-1xqe;
	Tue, 08 Dec 2026 09:40:37 -0400
Date: Tue, 8 Dec 2026 09:40:37 -0400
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
Message-ID: <20261208134037.GW1074888@ziepe.ca>
References: <20261123083337.2731019-1-aneesh.kumar@kernel.org>
 <20261123083337.2731019-9-aneesh.kumar@kernel.org>
 <20261123152738.GF179082@ziepe.ca>
 <yq5ao6bd9tb5.fsf@kernel.org>
 <DS4PPFA84FA90FCA130DC05201B99F39CE9E74E2@DS4PPFA84FA90FC.namprd11.prod.outlook.com>
 <20261201133245.GE1856591@ziepe.ca>
 <0a5cd563-bcc3-49df-aca5-9f0765990a45@amd.com>
 <20261207135024.GN1074888@ziepe.ca>
 <IA0PR11MB8302F3D11CD443B517AD8A4EE7562@IA0PR11MB8302.namprd11.prod.outlook.com>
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
In-Reply-To: <IA0PR11MB8302F3D11CD443B517AD8A4EE7562@IA0PR11MB8302.namprd11.prod.outlook.com>

On Tue, Dec 08, 2026 at 12:26:35PM +0000, Reshetova, Elena wrote:
> > The FW fix is trivial, just provide a bit to not update the digests
> > that the host can use.
> 
> I am looking at this now for TDX, but while such change is indeed trivial
> to add, I am wondering what value it provides.

It is to allow the hypervisor to audit the device state

> It certainly does not help against misbehaving VMM.

Right, it isn't the point.

> For well-behaving VMM, we can just implement simple policy that
> any measurement retrieval prior to the first locked TDI is never
> reflected in guest measurements digests. 

It really has nothing to do with the VMM.

Linux will offer two interfaces on the hypervisor:
  /dev/attestationX (for host)
  /dev/iommufd -> TSM -> attestation FD (for VMM)

The first one must NEVER change a running VM state. Ever. It is not
used by the VMM, it is not linked to a vdevice.

The second one is not allowed to change the host state, it is only for
the VMM to use to relay GET_MEASUREMENTS and INTERFACE_REPORT to the
guest.

The attestation driver has to implement these two restricted
behaviors.

> Or do you have a usecase when host/VMM (not guest) needs to collect
> fresh measurements after host accept? Before host accept the use
> case is clear to me, host wants to see device measurement before
> accepting it to the host TCB.  But once this is done, rest is
> governed by TDSIP and device interaction, no?

I don't have a concrete one, but I've heard enough people talking that
they want to continuously audit the system state I would not be
surprised that someone wishes to poll on /dev/attestationX from time
to time just to audit things.

But, the main issue is the above API split. Either you make
/dev/attestationX properly independent from the VM, or you disable its
functions when a VM starts to prevent corruption. You have to pick one
or the other.

Given the triviality, I think everyone should do the first option so
we have nice sensible APIs.

Jason
