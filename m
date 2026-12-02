Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796200373;
	b=4WUekuyasZM+H67nMfW6eG6MKK9LThyoniov7gVP4Dk85nUlLISoP9lWmVXsAjfqTTOO
	 cdF5dGU+tDUK5h8Tb56OM6EW46UdFljlx6GFYR9wNOVeS6/XO9qo6tepeFtfDq2VUKr88
	 fRPCz9SFVqkAvL6GebArjaTRpcUcIpfpgYE8OmFJeXpI8X4s9vPxwmfFa0BVzjBuVz6bC
	 frgUZaj9Cn7IjfoYu4OOeCSqPQPgJ6kDGFQzrJWvdLqu8bPOn5uNYbVdzTEz62pz9XnsA
	 YlUp6+W7XB9Wj/+klbI7AxRRzbLVS1wWYnhcIuoR75MDjBRIPt9haCQ5hAUuQavdo6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796200373;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=kpsSYU0K8zEDXvoeBsIeQZieWyIbBMD35jFmVCJ9P6w=;
	b=RaqHbwi445wUZ1KIBM3Gu/UKvDaciVOdwsT4GFnQgJqX56AJuz9QNkp02rsHylo6jNAJ
	 K3NO8Ow5BTGU3xpx5RVB6FDmM1IQQ+eCf9qOtAqw/9InlKkGR1JB4Gd7jNUv/97b82vO5
	 rJBw5B28gRyGEtVOb+NfVxLV7ZshBnuTYYd1xwao96wGMNOSx4sEo9bTVxI72T//Oig6h
	 YzX3S+YUlmj4VyXwGVP9clIphw0sWlSK4jGGicgolJMfRJZ7VIyIQm2K0XWF5mrh2X4fS
	 Xl+AeL8ODDkivlEmYIZ1ZC4JYo4xu73JaIKWvK3q3aXZu7cbpM+PG1vjp8aMFbN2ChA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tarunsahu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="fmqfBAq/";
	arc=none smtp.remote-ip=209.85.218.72
Received: from mail-ej1-f72.google.com (mail-ej1-f72.google.com [209.85.218.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED5A6606A32C
	for <linux-pci@vger.kernel.org>; Wed,  2 Dec 2026 08:32:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED5A6606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tarunsahu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fmqfBAq/
Received: by mail-ej1-f72.google.com with SMTP id a640c23a62f3a-c508f61e492so933932966b.2
        for <linux-pci@vger.kernel.org>; Wed, 02 Dec 2026 00:32:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796200371; x=1796805171; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kpsSYU0K8zEDXvoeBsIeQZieWyIbBMD35jFmVCJ9P6w=;
        b=fmqfBAq/lFlkNqZZREW87ZRwGNdJ/3opgoQWc0i/4EIs4StZRAidXe+7oEodeeVvOs
         JDnAfOL9TTsm1CaBNLnWCCOteQiG6CF1ZnjEfLhXzDGLQ//G57qN/g9974LZ+7dQgBBn
         wE9yt8DOyKpYKxp76jxgZtftEs1pE1tm/ZdhX2DS9yifDTl5ZGKG/IQCaI5pf5wbnmrZ
         UlE7O6RDfrEYL3U1DuIz0zqvHJC7O2hJZha6uY+HYXSCX7k3Vnkg/3g3a0Z2BeatJS8y
         6NQdStRWxTMPRU6mksdcdU0NiOavDIPgwWG/XaqYi2EPe0mMQPnoLFZrRP6KPZPGw6uL
         ikTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796200371; x=1796805171;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kpsSYU0K8zEDXvoeBsIeQZieWyIbBMD35jFmVCJ9P6w=;
        b=Z23iMTfk0fODvBIe469g9pNotfdHowWNjhNt2lX68yV+8xjFZQ0ypVVTGotlY8vDN1
         +2O2xT7kFrJs9IcXF5FwD5oLEtekj7hbQq1ATt1TSptJmXnnv9MVTVhefGylcbJfxtmX
         iUJFYveUjR/XTtm5MxuY2jBxM+066e4vXph3+hXAZ6c3Gp3zg3AtpmspXdH2x+gr5xXm
         ovS09UOgZUfyOZEXQGPv5EsMj89ytrGX7m1YxQs1+qs+TijnK4KShjvX6lU92LH9FZaU
         5GoyAS55HzhiM1dfCiVney9FFfpxVdrM8CRWY05svctiDPQ+DIrS3p01o/yg4fXdAENe
         2gZA==
X-Forwarded-Encrypted: i=1; AL+hErFsGErcWSJgy8UbeXClXe+fpLQ/OWKlKkcqag0iRd71H+/uy78IqigpIpPokadSnHRt7oUI81mEe7c=@vger.kernel.org
X-Gm-Message-State: APuU4Z9pPlEOQP+CH9H9dbEWQe9cmSxdNy3UBYMJp8eF1fQtIGUs25qv
	zNFp7TDOpcRNNlfzAa+/6zKZWfH9pauU4TTP5wI0oAS0tRQVqnSoB75PVeXMp+PINk93YrS1lVR
	eWVmHrL17Ku04gFCtnQ==
X-Received: from ejq13-n2.prod.google.com ([2002:a17:906:418d:20b0:c50:db6d:bc64])
 (user=tarunsahu job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:907:6ea8:b0:c51:3bde:bfd0 with SMTP id a640c23a62f3a-c513bdec070mr3323425266b.47.1796200370925;
 Wed, 02 Dec 2026 00:32:50 -0800 (PST)
Date: Wed, 02 Dec 2026 08:32:50 +0000
In-Reply-To: <2vxzcxrrwjsv.fsf@kernel.org>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261110050202.529473-1-tarunsahu@google.com> <20261110050202.529473-9-tarunsahu@google.com>
 <DMRP21FATCC0.ARAURXWV85JP@google.com> <9huzse13pxhq.fsf@tarunix.c.googlers.com>
 <2vxzcxrrwjsv.fsf@kernel.org>
Message-ID: <9huzse0g3wwd.fsf@tarunix.c.googlers.com>
Subject: Re: [PATCH v4 08/19] kho: block: Add the feature header to blocks
From: tarunsahu@google.com
To: Pratyush Yadav <pratyush@kernel.org>
Cc: David Matlack <dmatlack@google.com>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	Mike Rapoport <rppt@kernel.org>, robin.murphy@arm.com, maz@kernel.org, will@kernel.org, 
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

Pratyush Yadav <pratyush@kernel.org> writes:

> On Sat, Nov 14 2026, tarunsahu@google.com wrote:
>
>> "David Matlack" <dmatlack@google.com> writes:
>>
>>> On Tue Nov 10, 2026 at 5:01 AM UTC, Tarun Sahu wrote:
>>>> Precede struct kho_block_header_ser with struct kho_ser_hdr using
>>>> DECLARE_KHO_SER. Each block in a block set starts with struct
>>>> kho_ser_hdr followed by struct kho_block_header_ser. Serialized entries
>>>> start immediately after the header payload at offset fhdr->size.
>>>
>>> This adds a feature header to every block in the set, but the layout it
>>> describes is a property of the whole set: all blocks are written by the
>>> same kernel with the same header.
>>>
>>> Blocks are only ever added and removed at the tail, so the head block
>>> is stable for the lifetime of the set. I'd put a single set-wide
>>> header in the first block only, e.g. a struct kho_block_set_ser with
>>> its own feature header, and keep the per-block header to next and
>>> count.
>>>
>>> entry_size (added in patch 2) is another set-wide property that belongs
>>> there. All blocks in a set have the same entry size, so recording it in
>>> every block is redundant, and restore has to check that the copies
>>> agree.
>>>
>>
>> Yes, adding a ser_hdr to each block_header is unnecessary and also cause
>> 8 bytes to get added to every block. This can be solved like you said by
>> adding it only to the first block. But this will make number of entries
>> in block[0] to be less than blocks 1..N. I am not sure if that is
>> acceptable but if it can be then we can avoid adding ser_hdr to each
>> block. Same for entry_size which can be moved to the first block only
>> like you suggested part of struct kho_block_set_ser.
>
> I think it is simpler to do as kho_vmalloc does and just have a separate
> out-of-band structure to hold all the metadata.


Right, I will implement this in v5. Thanks
>
> [...]
>
> -- 
> Regards,
> Pratyush Yadav
