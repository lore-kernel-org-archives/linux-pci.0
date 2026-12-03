Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796322416;
	b=G4bCyyoU0sF/cZ6fRoiF/0UK002ebNuE85SDMMOKoqfRIvd2O7npiayFwtbJ2saUYq77
	 nBrrz/ynwqSpjHzA3PlKLpkQ+p7XMoUiOFm/z9uCFNclrzZhBQoK4BXwOzSsvyT8a8B3B
	 uQg0t8Ot6L5C2CX0DYjwjPAQmxPZ9agBE/Xq4wjCc3qAzb/ej50JytQ/QWJNtpnVxC5i9
	 pndemh9XKMEt8OxDY5KaDsun9yABe3Gjn1lFzEElTX8uOCk/Q3VxS4N6j1Leef9gVWxMQ
	 zVCFb7vijaFP4ckCasKZN8nXGYHy6b803KV7Jz9U58qv51PkIdWgz5CJP6CnubJjC2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796322416;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=mvDJ4eBVE2HO8VRrQZnMKX6ipreCNaZ92Ao9d46hd8A=;
	b=4+YBSjAAznhPiE26TnfIh72P08NYs78V7mzIf1/U/biv8ZDt0vb+RSpPBGyn9tjzHxi3
	 8h3Ce7dJRNxcPPug8uhqYhCMJfze8fW1sAwEAGYNxWT+q5DZjnHc2W5u8IQAfdrQvU7Zw
	 bI2raVpW3F33GURQcpA6mdXWVLj8AjIHRWf9dyPqp/WYp46ueL61M4t/+76ctWlf6Ieix
	 r/k1nFOsfL8OK5DzSXEDG7+/Ijei9ya26pmMvRHt3b64mzERqalo8GA7FRtGnfQ5xEpQy
	 xiTToNBEIMkMupBwjHeSMUpdL/ZeGXGpYF2aPRuQOxjXOR6hl2BPaUbib07qm1ciNew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tarunsahu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=d34kon+O;
	arc=none smtp.remote-ip=209.85.221.69
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com [209.85.221.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A76C606A32F
	for <linux-pci@vger.kernel.org>; Thu,  3 Dec 2026 18:26:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A76C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tarunsahu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=d34kon+O
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4aa0500c979so98371f8f.2
        for <linux-pci@vger.kernel.org>; Thu, 03 Dec 2026 10:26:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796322414; x=1796927214; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mvDJ4eBVE2HO8VRrQZnMKX6ipreCNaZ92Ao9d46hd8A=;
        b=d34kon+ObiljkmxELs4jJ8+Tq5wwGsb3t+smWdI0N5SpLWdbNL8y2BUMCO259+V/t4
         V+C3v508RbWLcmOnZct6q77egWw3moDDVlEoADs/HxLQQHsF2m6FDMa6O2fsHR8J6oBI
         PFhxuFRYkcGVWf1d7NGYDFEmlQHZ3n+udSvgxdng8UHxzi+dGcGMsPGTcoURxbOMHRUJ
         bvUwNMYvD76Jwl+rXaWEksbVYeSiUPjFGh2CB7DDm7L3mm7pvTjEnvq4fQ7gkGFXU13w
         2v1fybDSfsS28gJS9YEqs6T4nPHJUnFBY5lkjK4ttoZ10XQQHYObdhVUyCO2Zh/n1RD+
         9c6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796322414; x=1796927214;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mvDJ4eBVE2HO8VRrQZnMKX6ipreCNaZ92Ao9d46hd8A=;
        b=ySWvJUIsiTIw4Gfi1cfeNYMiA8Jaz0nPVy4E4RC+hIsmoXJmYaOLRov9nT1fQLzwlA
         PixjlTepiUsFhq4IoSUpiW6oR5KdQHeRwVwthDxZCNoNdOFnvAaDsI/EC828qZu3vdB0
         5rxLAwG9eJCQLjSOvx2j8yxxfpoYCqGGlgsXd7+SRSAoK5IF9QOjVhrWR30N0o/ZJKhz
         Hh8QXIQ5hgRZ6zfV5Nytm/36irDRCBz4EGMIfoiKZ2L0FTxz3dVodLSc9G7uva0YGFE0
         XhDQxp4c9C0V3C0Azz0thSwqTQtQdN5VEfk/nH/P7rRdNUtnsBCNJVpOvt7yy93NUeqA
         FRbQ==
X-Forwarded-Encrypted: i=1; AL+hErEQzcf8yjxLjhg9nGuGVqQo+v4JI3DxU8vJp6s9yhHzeGjOMM+hdgBm0BDjordPXt/NJcnLZUUKV14=@vger.kernel.org
X-Gm-Message-State: APuU4Z+rjQfbsVTJBE/97UjdQg5yrMmzftC/XbehKkPl8A+Te5lYe7Kk
	eQgSmugRiEnvbIrqmrjRf2b5wJyHAfcMEdQcKaLM29MyXdKHSZgL/dKBmcU3+rTGKsyQeFQEt5Z
	3HLb6eobwyVC3IIm+PA==
X-Received: from wrhm4.prod.google.com ([2002:a05:6000:1804:b0:4b8:1610:67ea])
 (user=tarunsahu job=prod-delivery.src-stubby-dispatcher) by
 2002:adf:e014:0:10b0:48f:bcdf:6f7d with SMTP id ffacd0b85a97d-4abb3c37b20mr66869884f8f.34.1796322414143;
 Thu, 03 Dec 2026 10:26:54 -0800 (PST)
Date: Thu, 03 Dec 2026 18:26:53 +0000
In-Reply-To: <20261115203413.eaa54fcba43adc22@chrisdown.name>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261110050202.529473-1-tarunsahu@google.com> <20261110050202.529473-15-tarunsahu@google.com>
 <20261115203413.eaa54fcba43adc22@chrisdown.name>
Message-ID: <9huza4mmnrte.fsf@tarunix.c.googlers.com>
Subject: Re: [PATCH v4 14/19] liveupdate: Add feature header to struct luo_flb_ser
From: tarunsahu@google.com
To: Chris Down <chris@chrisdown.name>
Cc: Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>, robin.murphy@arm.com, 
	maz@kernel.org, will@kernel.org, David Matlack <dmatlack@google.com>, 
	Alexander Graf <graf@amazon.com>, seanjc@google.com, jgg@nvidia.com, loganodell@google.com, 
	arnd@arndb.de, dwmw2@infradead.org, baolu.lu@linux.intel.com, 
	Bjorn Helgaas <bhelgaas@google.com>, oupton@kernel.org, alex@shazbot.org, 
	gle.com@google.com, pbonzini@redhat.com, 
	Andrew Morton <akpm@linux-foundation.org>, kevin.tian@intel.com, joro@8bytes.org, 
	kvmarm@lists.linux.dev, linux-pci@vger.kernel.org, 
	Pratyush Yadav <pratyush@kernel.org>, kexec@lists.infradead.org, kvm@vger.kernel.org, 
	iommu@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	skhawaja@google.com, sagis@google.com, linux-arch@vger.kernel.org, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Chris Down <chris@chrisdown.name> writes:

> Hi Tarun,
>
> Tarun Sahu writes:
>>+	for (u64 i = 0; i < fh->header_ser->count;
>>+	     i++, fhdr = (void *)fhdr + fhdr->size) {
>>+		struct luo_flb_ser *ser;
>>+
>>+		err = kho_ser_validate(fhdr, luo_flb_ser);
>>+		if (err)
>>+			return err;
>
> I think there's a problem with returning this error as it is. For an
> unknown required feature kho_ser_validate() returns -EOPNOTSUPP, but
> callers of liveupdate_flb_get_incoming() already take -EOPNOTSUPP to mean
> that live update is disabled. pci_liveupdate_flb_get_incoming() returns
> NULL for it, so instead of panicking, PCI carries on as if nothing was
> preserved, even though those devices may still be doing DMA.

That's good point. After looking at the error tabe, Does -EPROTO sounds
good when kho_ser_validate fails?

>
>  From a quick test with an outgoing kernel hacked to set an unknown
> required bit on its luo_flb_ser entries, that is what happens after the
> kexec, in that the PCI FLB is never retrieved and boot carries on.
>
> Could you validate the entries once in luo_flb_setup_incoming() instead?
> They are all written with the same header by luo_flb_serialize(), so
> there's no need to check them on every lookup. Going by the code, a
> failure there would panic through luo_restore_fail(), like a bad
> luo_flb_header_ser already does. If the per-entry headers end up going
> away as David suggested, then this check goes away with them, of course.
>
As per the recent decision, collection entries will not have their own
header instead they will rely on their parents header. And this
validation per entry will be dropped.

Thanks
Tarun

> Thanks!
>
> Chris
