Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796739212;
	b=WPPc3/Gac/EBKKDeg90QK9bnt4oVA5QyyhpeMgD42/2HlQ+JEdfMm77yzezgCge1CD/M
	 6U8wA/sbiIrXGLw1WCVfSEhpZedusUHY8UQZ2k6UomFPwzNTnKPM9zlzk6Fyp3oh0YFaR
	 BLCoZ9qqLoFl342tKuzE2MRxad5Tm9JYcB71ddQKAhKmZN5rxm0JRXPgeFz7Sp73ihfOf
	 nytMh4+Z9jFKmnBiF30WYB6r9AvT6o3Ac/aCfGdYKMFHxlv/JLdIPzRebEFn2Tn0TWZKh
	 OrK1q+LcLCOmNs5rOGsZWnGahY9QU/KxAPZKZxU4sq02OmjnrQks+qbamIE9NMeebcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796739212;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=8zZzrDc3KdvVyyGoYOAKnR3mHy6sIuXjyDAUiRd0kow=;
	b=mRGctarRexdFD4HCNO+dioxC9mVOmY5zOzNeefiwlKz3HNRTOjJhfFeSuyNNJMa4RrlC
	 NZwu8JGxjrLki7VK5seajvGGHVODf91jbsD2G1gHZvUWZ3bJDcEi98vQj0nZyP/OO7+SK
	 RiQd0GGJhZW0dNTa0fQHOpfjpCSbQR/G88TJzEQfbkYZkAFhgZIqDubuIvb/ShIxjraoj
	 5zvhdwlR3taCXGD1gHxWAE3T3C1VO/KaiA+jHKAQFmYFVs7zSvJ+jqGkztfxwCKGgcj0s
	 bedkdKOY4lszYdN2sjJh97zNRGrFh/IYdIPlAdy041sO3f/Q1sLhmr3Pg9gxQ3OxL9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=FPYqIzIy;
	arc=none smtp.remote-ip=209.85.219.45
Received: from mail-qv1-f45.google.com (mail-qv1-f45.google.com [209.85.219.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F607606A686
	for <linux-pci@vger.kernel.org>; Tue,  8 Dec 2026 14:13:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F607606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=FPYqIzIy
Received: by mail-qv1-f45.google.com with SMTP id 6a1803df08f44-9214032a2fdso39665276d6.0
        for <linux-pci@vger.kernel.org>; Tue, 08 Dec 2026 06:13:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796739211; x=1797344011; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8zZzrDc3KdvVyyGoYOAKnR3mHy6sIuXjyDAUiRd0kow=;
        b=FPYqIzIyrar+aK1ekcPgT/oxihMYM2RJqYLtfxl1ooDg+neiu6cQb8iiQT6DZ7JWOR
         xCr4IjSJzHvGHYUwOTDndhFK3LCTKA+iynWJhDLUQV5OnzCC7vzRCrPHSHLPsHZQeAcT
         9ia3HEvR1nMdYDEPRXtsNXZbKDFI1ltSWSiSC7wm4rwLMHjR6foo875CmuhAnBq6xVAW
         xfZw7wD3k+cMUpUv9dJVrqADK4qmrVbxPutukxrnEb023wAZwqjYF12Q+pnNAV6ajRcG
         O/aAte51HYcEORvKTmgz8BAgXM82OD9zBnj2HzSFnQSNHcd68S4c5s9KQhepWwtUkNO5
         SS4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796739211; x=1797344011;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8zZzrDc3KdvVyyGoYOAKnR3mHy6sIuXjyDAUiRd0kow=;
        b=Bjqjkfk4nZLFW7HjGeopAVycnyc3LN2iSW/4NfGCWgQ8Z05rUT9OWRnm7/dGha+XOs
         S7p+phN0Rv/61lXd9c2KmDoqvaGFmNSHDeYOp6P2Z3cYS3srlLZjxVT1oOn3i5965F8H
         Ujbp2+FH2YPVGWx1XrZ5qXjNWhdWAipYnN43U0Amiw5buEXWKit299W1ccAu84byj5qz
         KwwbboPwAOuFB6dRt8Et5N5BXKcamkLtf6GL4PCKvAzKU9JBSuxwjLxcpQg+EZCCp+z0
         CqO2F9C7gYjvj3g2+qDHQQl8Y4cZxWpC/rNXz+j8ozrEBsv4fE3cfS4AcbydibhWv43C
         F5eg==
X-Forwarded-Encrypted: i=1; AL+hErHZDLfDeiqeLIddzVhTS3MQXycxXLzgfGwS8Cj1ummWbrU6r3Qxw0F85WNopO/sSc+dg32YrFJwqC4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGgrD4QJD93rGiBBM+4YU5akTDDhq7C1WpTyjajy5KMW/+4FTqT
	QNOJzFhFu5b48b15G5vbMMGkGxFl/KSoHaVylUekxWQ4yYPzt+JfgQ7ftOHKLEVAF3U=
X-Gm-Gg: AZFdTZfm2dEOazN7vUEjmlPAld6q1nA6Uq9wzlsc11jKzOEUGH9AM3F2q6ZWc3zeUKt
	1Gv6iaKE7hpTJjO76vCKBGihOWlX7dl46znsVPoNuGa41AkPoNKPnJEB7rG1xFkInO7KeX0T/Bb
	Y7nxOf2KVefCe9ZL05jTNZk5hbhU0wtf5APwwcg9XQMZ2L0rD0Zo9stPuT+6Uku3JObMMXqkGfd
	UBYx+LbKlP/Rr2ZiSnWjo+HfnXKkwr5UBVPEkQ5PRMkzunyVcncQLKUAw1WTCNEiz1mlhllg0kT
	XANxGdzRwK8dfqEC0/QSmt5sqVF+7IhdbTqvbTpXiQPO7jRz4I2+zf5rePHGwnl2nvYkf9o96HK
	144giVYJ68XQv8QRdwRI1cK60dPIXoJ0Y0IdqxpckTc1+CidYDchxSiK9LYIlJshI7GmU10VYPW
	4715+kDzPR52IHzeVkoh+IMdhUUWOtfvpFHKyYvjXePnfPikT7/NEArLVgL9Uv2ZPAx+OCs+8va
	i0N9CkLxDOdiUbABh645ctrfiRldL1iGOfEKI7jGhm0ZxX7jZByIv9yJpSiXOPNgHz4zOo1g/UK
	djeWhsYKqokdrOmjAvtVO074NdbO6Ga/TuO8P0ruhW4zcdkjN/yj2Cctsm9U5Qym58+blNjZR3J
	6bSkASROn
X-Received: by 2002:a05:6214:1d2c:b0:91f:808:3ca3 with SMTP id 6a1803df08f44-921e23b8395mr213859086d6.1.1796739211340;
        Tue, 08 Dec 2026 06:13:31 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e04e24efsm115132816d6.6.2026.12.08.06.13.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 06:13:30 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xavwg-00000003Wwp-0o86;
	Tue, 08 Dec 2026 10:13:30 -0400
Date: Tue, 8 Dec 2026 10:13:30 -0400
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
Message-ID: <20261208141330.GX1074888@ziepe.ca>
References: <20261123083337.2731019-9-aneesh.kumar@kernel.org>
 <20261123152738.GF179082@ziepe.ca>
 <yq5ao6bd9tb5.fsf@kernel.org>
 <DS4PPFA84FA90FCA130DC05201B99F39CE9E74E2@DS4PPFA84FA90FC.namprd11.prod.outlook.com>
 <20261201133245.GE1856591@ziepe.ca>
 <0a5cd563-bcc3-49df-aca5-9f0765990a45@amd.com>
 <20261207135024.GN1074888@ziepe.ca>
 <IA0PR11MB8302F3D11CD443B517AD8A4EE7562@IA0PR11MB8302.namprd11.prod.outlook.com>
 <20261208134037.GW1074888@ziepe.ca>
 <IA0PR11MB8302692E1DBE7F9A92462622E7562@IA0PR11MB8302.namprd11.prod.outlook.com>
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
In-Reply-To: <IA0PR11MB8302692E1DBE7F9A92462622E7562@IA0PR11MB8302.namprd11.prod.outlook.com>

On Tue, Dec 08, 2026 at 01:54:31PM +0000, Reshetova, Elena wrote:
> > But, the main issue is the above API split. Either you make
> > /dev/attestationX properly independent from the VM, or you disable its
> > functions when a VM starts to prevent corruption. You have to pick one
> > or the other.
> > 
> > Given the triviality, I think everyone should do the first option so
> > we have nice sensible APIs.
> 
> I think I will have to do option 2 anyhow since once I move
> measurement

So you want to block host audit? That seems like the worst option and
TDX will be deficient compared to other arches..

> digest to be provided to a VM per TDI with VM provided nonce, I have to
> bind this mapping in TDX Module. And once I have this binding, it does
> not matter that the interface host uses to request measurements is
> the same,

The binding should be established directly:

1) host creates a pdevice object representing the PCI function and the
   SPDM session

2) VMM creates a vdevice objected based on the pdevice from #1 and
   associated it with a specific VM

3) guest through VMM requests a measurement. VMM translates this to a
   vdevice and triggers a measurement update for a vdevice. TDX module
   knows exactly what VM, vdevice, and pdevice to use from #2 and
   updates that vdevice's digetsts.

   Since it is all tied together with secure information in the TDX
   module the digest always reflect a legitimate fetch for that
   pdevice, for that vdevice.

4) guest requests digests for the vdevice through a secure channel
   and verifies they match what the VMM returned

5) host requests measurements on the *pdevice* and no digests are updated

It is logical and doesn't comingle things that are unrelated.

> digest is only going to be updated if VM asks for this measurement
> (per measurement provided nonce).

There is host provided measurement nonce too.

> I also find this option stronger/cleaner since it does not rely on
> host indicating the source of the requestor (host vs. VM) but on TSM
> knowing for sure who requested this and what action should be done.

How does the TSM know anything without being told by the host?

I don't think there is a strength issue.

Jason
