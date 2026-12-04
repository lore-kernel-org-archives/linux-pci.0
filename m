Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796407487;
	b=KRYO0Lw0+ZoQ3qZHlmrywE3BELj9EY2r07XH2NKLZCnvsMWT1XI/R+DbMF79fv/0ZxYV
	 1mEG+xIPS9gjYfHLan0itOb6Ik1iOs1Wd2wTd/qEc9IqHdFCUBy01pYR/mTGnM0cOJG9l
	 Z1FbPPkCY8xyaN8z0KVd8tB+1V70lvrHWKyo1k7kT0J0yuh0SUCK2Sm4kwIph99v7DJ7P
	 +XyHQyMN/RUEfijaYF3pSMgIi4hHUI9SkMuVR+aZwLRqe/NWGsIir9iuLx2R9dvWmB/1D
	 ++SbS5cSCYefTMMXYTVY1NVhCUv9znTMF3P6kUOQbr9mZ6jUkTI/OUlZJ30rPREx8eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796407487;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=/V9le4ZMpUs33hM+HH9I61H2u34y7LjAEY0w0tWEomo=;
	b=yIP93CiQqLCIuAEvj+I9tiNrWtMVJvVp2pCHgT1ZggCH8jrFWuuKp47VlJal6aS2McVs
	 69e1Q1ypTHfsWBxicGApke1NDfEZqLSCuCMj8Dz58btr5/rl18nxX8t/W4vPyoRvAX4eP
	 ngR+8COwyvel4VGJincXTrspAfIMhNYiIuUJTPXnfqw7zYp0k6XUTOf3qNKKKEX3eKp1H
	 xrd6iMDoQ8n683m2wQXRJW+5JoMBlSFEBhR9a2NCNxca9E0El5noWcV3Zrv+9jYs1RDib
	 8LSUTZRXXVw9LohpaFpVgJQFLbaoihm3KzbYOrZ2H0GLIFQBfIPtvOT1i1uiIWFn/Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=GpLNvvqw;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD4BE6070DB4
	for <linux-pci@vger.kernel.org>; Fri,  4 Dec 2026 18:04:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD4BE6070DB4
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=GpLNvvqw
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-386bd881d39so2208331eec.1
        for <linux-pci@vger.kernel.org>; Fri, 04 Dec 2026 10:04:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796407486; x=1797012286; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/V9le4ZMpUs33hM+HH9I61H2u34y7LjAEY0w0tWEomo=;
        b=GpLNvvqw+blKmlUD81t/Y97Py2yI2jKKwTzV+5Dnji2gW5t8leHxlm0gfi+/Nazj1g
         W5z49sh19ujS7su0tWREiZClUNnWE+jlRcmo74uhlKmawP7jYoKIzPzdmztqUCLyp4CG
         OJwW0t348lMVMShauFCHzxEIfAqL+E3L1UQ032Bnc+QtROaelx6FEZ2RJ9E4iuqyxkKy
         mHKVr7AJue3o4fnaQAZ2cq9Z7+olxyAxDZZ51sgavrUSIZShsEG/IVIrsGUau078KIV8
         WQGFcxZlASODDGc602YMdlzpyweb69TcwUisJDCybBtdidiHjO5NEfxFlM17AACqUdZr
         EVbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796407486; x=1797012286;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/V9le4ZMpUs33hM+HH9I61H2u34y7LjAEY0w0tWEomo=;
        b=C+psAgc7XV2CsX8dNeJYcXpc0qr8waYxBzGvzte6AglopyFtFwrepEGmc/xLR+tUpk
         D+pvWsO3OvbbJ0hg8SoN20RPY6AlkN6xkqke5O/c3TIa8qHPUMc2ERju6VO/yL0++FOl
         vsMyNDIIwWSMtuyluyGTx/1B9O9j/3FYEiv3BDcXliv73rQovUTcfIPq+SUno4xIxk9y
         AImKiP6dSw2ad9dznzbIVlkHyPykxayq/2PGkyyiymTBPqaVdyhgWI4AfFyQD/Tvh6TV
         xVLD2wVW0TnuBK3N6Az2foVkrWeE95Apo69Q/1HeRvjzvpVioJ6hY/EVSZHRvCO5q39E
         EOuQ==
X-Forwarded-Encrypted: i=1; AL+hErFc9aUSujvOr+qwV+Hybe1NEB9LVPGot2GmXoE4pkNWQOG9ztlby5K++2GzMf3STJgO+mmgE0gHNL4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFRHd9bgWBoU/o88bGY5dTW6uH43aT+LekMJhxtptW00pNdtom4
	q9II912VO2uvYa8Bqgy3W0bmbmcR8D9F2vD13rjnDqkHOfZNjM7qGqfjyQVU7Pio1nk=
X-Gm-Gg: AZFdTZczo+tC4W/9HY6ZiR9mz7soVWLx5cl6sNrKYLRy6n9IFlkQWPM5GXas//F8Wr+
	2ovLlFv6ghmUY7AJFsy5LlTVLXK2VoKcNN1B5knJRQJApYpxnFmJo3vxSSZpvz+2cpasGugOGwu
	/XD/NUinbqEfqYa3Ya55bgRmmFTa3/pwqyEZNiX5N9BhfwaPqL9XPDWXbg9BDpMBkgUq9rCiYgn
	G4a8nUOmQ2A5UaT8NfvfFD3C4wSyoOiGXy2zxMl9YVw8lhmnYlWh8nYFjMA3MZvIqKSssXYkPhg
	0/ImfY6WIR7uwDywQ/uTIsWC+VzSvdAW8kY+hD7kXTMhVR/9zKnxycrOesfMn9mZO/MMzK5U8O4
	n9L54HV0mADcd9u2QPtMJNPre2emE0YXGdySsWfXG23ydFVgAKH3HQ8BhNN3iTiyMyunuTz2JKJ
	i3VORfZxxcypPlJxJD/ccAYXaWHeoCQDjFycG7mpJCmXyCttj7rmGx9RNeOfupF6/zF+Hr+i0sd
	4O6nibNF83M4oOHX4lefR/dfdqYaguoHQELMeNpMjcc6hwO7/MIjAyT4PRWRcsJ1ObrrrakKiDG
	ae051Rn8gLRqD129UJzgkFE=
X-Received: by 2002:a05:693c:41d8:b0:387:4d80:eebf with SMTP id 5a478bee46e88-38751fc92a7mr2750584eec.5.1796407485857;
        Fri, 04 Dec 2026 10:04:45 -0800 (PST)
Received: from ziepe.ca ([130.41.10.206])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bdedbsm9915508eec.12.2026.12.04.10.04.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:04:45 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xZXeG-00000009rG9-0dgf;
	Fri, 04 Dec 2026 14:04:44 -0400
Date: Fri, 4 Dec 2026 14:04:44 -0400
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
Message-ID: <20261204180444.GK1074888@ziepe.ca>
References: <20261125081121.379481-1-aneesh.kumar@kernel.org>
 <20261125081121.379481-9-aneesh.kumar@kernel.org>
 <SA2PR11MB4844600B28BE9E496F1AE3038C4B2@SA2PR11MB4844.namprd11.prod.outlook.com>
 <yq5a1p7y4w3k.fsf@kernel.org>
 <CO1PR11MB48352BF9E5D80789C08B345F8C4B2@CO1PR11MB4835.namprd11.prod.outlook.com>
 <20261203160113.GF1074888@ziepe.ca>
 <CO1PR11MB483538DA67A1F219CE2024508C4A2@CO1PR11MB4835.namprd11.prod.outlook.com>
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
In-Reply-To: <CO1PR11MB483538DA67A1F219CE2024508C4A2@CO1PR11MB4835.namprd11.prod.outlook.com>

On Fri, Dec 04, 2026 at 03:24:55AM +0000, Tian, Kevin wrote:

> I didn't follow the attestation part closely, so may need more background
> to better understand the open here. I vaguely remember you gave an idea
> about returning a ctlv fd in vdev creation, but not sure whether you already
> covered all your thoughts there.

Yeah, that's a bit separate

But you can imagine the system as a tunnel,
 1) The host gets an attestation FD it reports SPDM information and
    the host accepts it
 2) The VMM gets an attestation FD and it gives the same SPDM
    information and maybe a bit more, scoped to the VDEVICE, not the
    physical device. So collection actions on this FD (only) cause
    guest visible changes.
 3) The guest guest an attestaion FD, and it shows the same
    information as #1, in the same way

The attestation FD is reflecting standards based stuff, so it turns
out all the vendors have or can align to it, in all three
presentations.

Then there are four attestation ops:
              Physical                  Guest
 prepare      VERSION .. GET_DIGESTS    TDISP LOCKED
 start        KEY_EXCHANGE .. FINISH    no change
 get evidence GET_MEASUREMENTS          GET_MEASUREMENTS
     	      				TDISP INTERFACE_REPORT
 accept       Load IDE Keys             TDISP RUN

and the device trust sequence:
 trust=full
 bind         pIOMMU to DMA             DMA_ENABLE
                                        vIOMMU to DMA

From a user flow on the attestation FD the same code works on guest
and host just as well.

The goal of the secure world is to provide the fullest API surface and
make it 1:1 between guest and host.

I don't know how the VMM will relay the TDISP locked/run ops right
now, but the guest/host side seems to be working out.

> 'lock/unlock' sounds directly related to attestation, but I'm not sure
> about 'run'. Is 'run' state triggering any specific action from attestation angle?

For SPDM, to be general, we have this notion of 'accept' which means
the userspace has looked at the connection and device then approved
it.

Upon approval the kernel does 'something' defined by the driver
that created the SPDM attestation interface. So it is fine for Guest
TSM to define its accept action as RUN

This is also convient because the session binding from LOCKED -> RUN,
that proves nothing unlocked it, is contained entirely with a single
FD under a single cookie, which seems much more robust than what we
had with sysfs..

Jason
