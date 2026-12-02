Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796244190;
	b=roiBjtwORmcleoTefMy/ObCt0jt1vUSQJpTkXLhKIVbOcm8HCRe/6faqgxV3erTfClE2
	 NHKCi5Cz5xfInDElvywJa87fKYL6Ye1l4YkM6obI1dXh6SetVqvOkUEP7LprBJJ5/jRBT
	 2hvB8owQV3lhJGmxblDPVCIia0pV0ERF0/pNQobuif267TCWfJTsMCGboAoUJOQJnRIHl
	 +OzXDi75jHPJ47fFGJTDrSrKRksdi6PP7vxryzRDgUIDdopxZMSM6vbVY4zmr1/XsEQ2d
	 1Lb4/ISFuff6cl2S1ZfXcBswEh/hDlStT1Twkbw7kBH5/foM5uWxTIRTlPcdmVZ91TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796244190;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=QCC9O2ptNhRdDyCbjN9sXUsQ1+vsrkEmfu6nZ/hiGcc=;
	b=OtYhcBxqXowbMa9JPH2Laxo4R8sn2PBf8oZg0eTck86fAIEx06l4pieL5jSaZatgiaVs
	 RxVKxRrUZ4eTZBHRNsx32CGV3ydbpGp9v91kquZ/nydgW+rrby8MgvLW6mD91tKbCMEyB
	 cKtfVpUr6aSMcqw6EgCa+xdJ1tx+zMPbBQZ5nx9F3Uo1HfbIFQYnkLXJmP4yG/dpj8QNn
	 PhmU1plaF34qvbswvKBH3Szo2vZew4+lWo8Q0uGuf1NnZ5yRFVa6ixBlvsE5xTzJzi4A6
	 aa8mYptLW2eXjTl76oQH5XFJx49R45yA6Sc69uyfV6UA6/78TNhLGm/AdnHVdys6kmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tarunsahu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=G3DRPuxw;
	arc=none smtp.remote-ip=209.85.208.71
Received: from mail-ed1-f71.google.com (mail-ed1-f71.google.com [209.85.208.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F2E9606A32F
	for <linux-pci@vger.kernel.org>; Wed,  2 Dec 2026 20:43:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F2E9606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tarunsahu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=G3DRPuxw
Received: by mail-ed1-f71.google.com with SMTP id 4fb4d7f45d1cf-6b4f1fcf171so1266136a12.1
        for <linux-pci@vger.kernel.org>; Wed, 02 Dec 2026 12:43:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796244189; x=1796848989; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QCC9O2ptNhRdDyCbjN9sXUsQ1+vsrkEmfu6nZ/hiGcc=;
        b=G3DRPuxwcZs5tQicy3A2aDyoYNcjCnDYGRA/qSHwIxOH3K1r9OtSUVucQtjX28AG7k
         wLUbVDWBladW/pNHJa8Exd6uaN0nFXqZcdW5NvBc03XW6Htd30KK22Ubg1wBfMCPL/3I
         4FjULyedcaH12eUwjjbMJTOPCxBuYdY10R0Z9xI7h7ML33aYRG0Mg9asMT0d0P/k/LZJ
         xf0YQYquJeO+3uHGw7SbsdEr9su/tR6QuAM3gfwOEtLoAcG9mnOSR6hgsVtgidLptqBl
         gqmvHenPQqZ502MjrGe1mAoDtKtPy6ghOWoxz1BNV40Sv/61rSGpUgp1N4YLbQl97biK
         2jVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796244189; x=1796848989;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QCC9O2ptNhRdDyCbjN9sXUsQ1+vsrkEmfu6nZ/hiGcc=;
        b=uUJrQNn5DLTyQ+Mwk0Uj05RonJCAoF9L5j6RenWTqgrF0Omm2QH9lc/9zBMblALZSf
         p8IaTuX1Ls/3UDq7aNBBNKAb1uID77vkzMm/RqAfo7Fj8qv/0c0x69WeROO/YXDppla5
         VMs/fLkCq/kNNCrd07yJC6ztdajID6pTw39fvZVTlV+ccwyVcs5Ba9sK5oBnQCkf+rQU
         hc0QV4BvBRqhwuzA53fyryA7yNaFJlvlRKY4RBwqj/UGRXxrlT9Sz7uHnGnjS7RfDiMC
         Og25vQ5XRwWx/JnlOvOhqQfXl1bPJ+dMTXy1o6swlq8vsN8xU97d/pE0LlaZlQch86DC
         Bs8g==
X-Forwarded-Encrypted: i=1; AL+hErG4Dv1DgoDFF5gAioJ+Rzip+5POcwOjCBHUMNOmioss1zFV9OpqDLzr2RH9iY3M+2cZ2krWYBFyO3U=@vger.kernel.org
X-Gm-Message-State: APuU4Z87tV/RhdjRqsC8GL+feCVS6RY6HdLif7ioZgV/IcZJWfxAPzSZ
	Sf31jiCiWIOlO9W1Hp+CVY/xnlCktv1rzQOIWCC5cfn/UIgFxRRQ0m62CF6g4za3oodiib8rWb/
	+ogoIi5M7N52R3aeHWg==
X-Received: from edew5-n2.prod.google.com ([2002:a05:6402:a205:20b0:6b8:785c:1f3e])
 (user=tarunsahu job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6402:1950:b0:6bc:31f7:146a with SMTP id 4fb4d7f45d1cf-6bc31f71491mr5776591a12.26.1796244188486;
 Wed, 02 Dec 2026 12:43:08 -0800 (PST)
Date: Wed, 02 Dec 2026 20:43:07 +0000
In-Reply-To: <2vxz7bhrvrx1.fsf@kernel.org>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261110050202.529473-1-tarunsahu@google.com> <20261110050202.529473-6-tarunsahu@google.com>
 <2vxzo6bbwlqv.fsf@kernel.org> <9huzse0imhob.fsf@tarunix.c.googlers.com> <2vxz7bhrvrx1.fsf@kernel.org>
Message-ID: <9huzjylro1lw.fsf@tarunix.c.googlers.com>
Subject: Re: [PATCH v4 05/19] kho: Add feature header for fine-grained ABI compatibility
From: tarunsahu@google.com
To: Pratyush Yadav <pratyush@kernel.org>
Cc: Pratyush Yadav <pratyush@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	Mike Rapoport <rppt@kernel.org>, robin.murphy@arm.com, maz@kernel.org, will@kernel.org, 
	David Matlack <dmatlack@google.com>, Alexander Graf <graf@amazon.com>, seanjc@google.com, jgg@nvidia.com, 
	loganodell@google.com, arnd@arndb.de, dwmw2@infradead.org, 
	baolu.lu@linux.intel.com, Bjorn Helgaas <bhelgaas@google.com>, oupton@kernel.org, 
	alex@shazbot.org, gle.com@google.com, pbonzini@redhat.com, 
	Andrew Morton <akpm@linux-foundation.org>, kevin.tian@intel.com, joro@8bytes.org, 
	kvmarm@lists.linux.dev, linux-pci@vger.kernel.org, kexec@lists.infradead.org, 
	kvm@vger.kernel.org, iommu@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, skhawaja@google.com, sagis@google.com, 
	linux-arch@vger.kernel.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Pratyush Yadav <pratyush@kernel.org> writes:

> On Mon, Nov 30 2026, tarunsahu@google.com wrote:
>
>> Pratyush Yadav <pratyush@kernel.org> writes:
> [...]
>>>> +#define KHO_SER_NR_FLAGS(nr_required, nr_optional) \
>>>> +	DIV_ROUND_UP((__u32)(nr_required) + (__u32)(nr_optional), 64)
>>>
>>> That's not number of flags, that the number of bits in the bitmap.
>>> Reading KHO_SER_NR_FLAGS() would make me think this is just nr_required
>>> + nr_optional.
>>
>> I could think three name
>>
>> KHO_SER_FLAGS_SIZE
>> KHO_SER_FLAGS_LEN
>
> This one sounds the best to me.


Just to be sure, your choice is KHO_SER_FLAGS_LEN, right?

I will wait for others if there are no objections.

~Tarun
>
>> KHO_SER_FLAGS_WORDS
>>
>> which one is more clearer?
> [...]
>
> -- 
> Regards,
> Pratyush Yadav
