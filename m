Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908872;
	b=ykpfkSoGaE7vVuSSICnym13phqlP+gBmMUjJ9nIYxtsreSr63ey87MSgGjM8+i0T4dmk
	 5Xpkvqp6vdHhio6j52T4gYzkBhOD6MA/wwhzCPJnFFrJjmfrVCgiexZPwzpJWXv+rdvLE
	 kNMAkO+Sbu4K5gTIy7fUzQVW2Z83vQCKwMzUi22ifV4vL4NbIQadRrIXECCgoklDZCHoU
	 kMEh0H+VDYJU2EOjHVC8tWHrN2+lB5s1JiWYJqxdO1mYdyK4kefpNR+diFiLtu30fmMQW
	 h3BRwsduRrvDNZZGan5h194BPLm7EMOy5ZaDeEwb+FU6vLyjYXvN7T8OAyP5yJgpprA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908872;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=DOMOahYSaqQS2cE1qpbCAEvI1FnM4uxoIUnzv5qsZ+w=;
	b=BL+1dKyJe4h4Aiy66WW6Js99n5lUztXi/QMekFVN/jLYiPtUstTM+GNq6o/EbItXrqYj
	 vWhlLCHSjHYjo1t33MVJCC46BCwVRwCbRgZXHAcglgKfOznkVfzeZjs9PB+Y6KuhNsDjP
	 PmXVZQYD/68w1WdXKQmruGuhZcvsBj60HmXiVBNGf06YmcnxX9e26i/UQhCIQ6LaHanqk
	 9rHuwWvXl+MNYptPXb3iW7tMWQ7j/FniiO2EDhJsg5WNYhOvlpQp0CEDITztPCjunOpXj
	 6GcG8qLOtxjk8T0a+CDo0xJtmmnB6riEakpMuq7Q8VmYxlSkn1Zf8TdWxKCuXKDoWJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=AUh7kLWw;
	arc=none smtp.remote-ip=209.85.219.43
Received: from mail-qv1-f43.google.com (mail-qv1-f43.google.com [209.85.219.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92B4A606A31D
	for <linux-pci@vger.kernel.org>; Thu, 10 Dec 2026 13:21:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92B4A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=AUh7kLWw
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-921e822b7f1so27145766d6.3
        for <linux-pci@vger.kernel.org>; Thu, 10 Dec 2026 05:21:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796908870; x=1797513670; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DOMOahYSaqQS2cE1qpbCAEvI1FnM4uxoIUnzv5qsZ+w=;
        b=AUh7kLWwi4054TtT587Vnsj0fa+2Xdg/w6auOBlZmkxAYeSgLysOb2NuJpllaI7yO6
         vLYQVjfxyKGv1CPbC1Cd5EcEneP1gY4WYGiDAK/v4C/vpzEDZy7juwg0zbdoWNF9vgoR
         iqh4Y3V34ThVSsNscndaY2E7fCLnAV1psO6kK/cpSAvUWwiJwZKsofN7kd6JPVqCsm7B
         St+t/Nj14oNA9oQAHyUqcWTuK0ds1NtL3pYK43pUBYxfwD5P3Sj3yTXEkpkPoTPlAWoR
         xm/ds8xDzGD3f21ZVDUj17HkptQCsTJAixmwghQ17ssbPRYOdDQaiCFweJ76kET5TnAh
         Hcew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796908870; x=1797513670;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=DOMOahYSaqQS2cE1qpbCAEvI1FnM4uxoIUnzv5qsZ+w=;
        b=RppRxiqjHQjUxIWG5FaQOAvdzAWAvJKekjzzGPe8S/h2UkIVG78LXTPnWn3Ar9gX4A
         TqOGN5WbhhU2MdiGJh7EcN6zaSv8JcIKatrdvA/SJrHsgScQi+bAyf0ej0XM1Q4vvnSy
         QsEknuKfIcjp80wrk8L/KNRb7buGuhTjeVle3gDiNLZcseSvgf6vN93/rkMC8Wr7fbxZ
         HwXZOg6wHP49LorqEB7R67lB244wC9IzYHZFxFztGQvhOlUpV8DOXcgT1njSprlaaVG/
         87fzYb2NVddTECxXzReD/eDFY2+L5YcEI2vHAsUFAGUK0prg6MqHxWwGyYMSaY2gWcKH
         Z38A==
X-Forwarded-Encrypted: i=1; AL+hErH/EAKb+uRkpd+ajtG7GvAqsFrvpAj8fz0PTdtcpYjha0rP9DewNrLvtI/64U1YmmnIgXxipbB2KXY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEck7KSiAWTOYjkx6vvt38GAw3TGuKWKlzSXuNEDxpNwPygzT9/
	clSxUAQxubZPTbRwSPbKjs0N42p1ffJhH2DkFwZWg18RtVJuYJ6/6F1GFwq4YJVrJWU=
X-Gm-Gg: AZFdTZekXIFSz5cA4oFGFsnUgMcDOW4g3Ec4KV27GFNqrntoFn85sqNTZq2/o2A2KSZ
	iOzR61IH44jNAjJs1Hf4pfHWJ7atzew8+UdUjJTFBkBLSxUoeQ/CW0JXI8ftJYxsHYU5hMvSEno
	Tt7cMHM88sxAVKJXqBZUfXi+EHs2PRAVduopDpwLJlKwcT1q2VotKb00GTM7UfcEM52d1KdtXXI
	YeB4+TYLQpEzm87xKa0nlJ9f80Ckey/6qN3z+pnMy8tU5q2TnyjBSRamVmD6GamWkJ/vM/3rw5O
	zQStCX0q8RywBHsZPVl0xFwlWgPV1wUvPGSISopObQ06u3ijflvoWWaGQSQzNavHroCnKmOyTyf
	pm9+OZHUNPFs7HcCVbhHh8bqj/nWL9CsruAGyjWfRseNzjKcBnnqm6E3wEPfePFkBuIRYCMZ61l
	NlbFBFRWw3k3wrdW8P6ZX5mmB0ndjA/b91rpzLy3vVKlPZcR73jFDWQ+3CP7bhIJjO1+nhb7Ct5
	runOcMX82ji3mrxsuaKhaQkSldpXU/O5wjPJAYak9jBXDSyiznUYSD/nJDRqyyZdgJ2v9mcMsdr
	xU2xcPpHB1W6CCP6Def8ki+fZ725Jb0Yc1c2NpPeL4Dtj9pY5Mr4Yz5afA33+RcStdrFOCCajw1
	FhfdBJBMwuQ==
X-Received: by 2002:a05:6214:29ee:b0:921:5fda:931c with SMTP id 6a1803df08f44-923c36f6be2mr93987966d6.33.1796908870308;
        Thu, 10 Dec 2026 05:21:10 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c316d295sm41805466d6.28.2026.12.10.05.21.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:21:09 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xbe57-00000009xii-01y7;
	Thu, 10 Dec 2026 09:21:09 -0400
Date: Thu, 10 Dec 2026 09:21:08 -0400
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
Message-ID: <20261210132108.GB1855835@ziepe.ca>
References: <20261207135024.GN1074888@ziepe.ca>
 <IA0PR11MB8302F3D11CD443B517AD8A4EE7562@IA0PR11MB8302.namprd11.prod.outlook.com>
 <20261208134037.GW1074888@ziepe.ca>
 <IA0PR11MB8302692E1DBE7F9A92462622E7562@IA0PR11MB8302.namprd11.prod.outlook.com>
 <20261208141330.GX1074888@ziepe.ca>
 <IA0PR11MB83027C97E2AC18BCE0201BD1E7562@IA0PR11MB8302.namprd11.prod.outlook.com>
 <20261208154010.GY1074888@ziepe.ca>
 <IA0PR11MB83029DC1FE5F3035779FFB83E7552@IA0PR11MB8302.namprd11.prod.outlook.com>
 <20261209131840.GC1074888@ziepe.ca>
 <IA0PR11MB8302B25FD73F82E74E7971C4E7542@IA0PR11MB8302.namprd11.prod.outlook.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <IA0PR11MB8302B25FD73F82E74E7971C4E7542@IA0PR11MB8302.namprd11.prod.outlook.com>

On Thu, Dec 10, 2026 at 12:49:26PM +0000, Reshetova, Elena wrote:
> Next, when host invokes TDX module to do measurement fetch
> on behalf of guest (and passes the guest nonce also), TDX Module
> based on earlier recorded information can determine who asked
> for this measurement request (given that nonce should be random
> and bit enough collisions are improbable) and would know that
> this this guest above and update digest respectively 
> once it gets measurements.  Having host indicating his own measurement
> with some input bit helps here also just to save time for TDX
> module search, but it is no longer required. 

Please don't rely on comparing nonces, nothing should rely on matching
random numbers when we have definitive knowledge available. Just use a
bit.

I still don't think there is value in this complexity. The hypervisor
can still trigger async collections since it sees the plaintext nonce
and that is the main issue..

> Yes, digest storage per function is what I meant when saying we need
> to store digest per TDI. Our minimal unit of the control is TDI
> in FW, so this will have its TDSIP report digest and its measurement digest. 
> The fact that all measurement requests are handled in practice
> by device PF is separate, but guest requests measurements in the
> context of a TDI, not PF/physical device (which it doesn’t even see). 

It is normal to assign a PF to a guest. Make sure you support it :)

> > It is OK, but again see above about "tsm provided nonce". If you
> > expect a collection to happen before the vdevice is created then you
> > can't store it on the vdevice.
> 
> Yes, but this collection will be done only by the host right, not guest? 
> For host collections we will store it on our analogy of the pdevice. 

With TSM provided nonce, I think the idea is the host triggers a
collection, the TSM stores the digests, a vdevice is created, VM
started, guest observes the digests from the original host collection.

IDK for sure.

Jason
