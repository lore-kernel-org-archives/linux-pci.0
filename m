Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796172172;
	b=IInRbztSY0t9jKKfngxYYKfeP21tHrpRTZR5MdONFabqUMwOzMzzsb5Vp8hIa56hQcQq
	 B3I6nh0wIRUrFsYVV7KYdHsARe26CxiFtF8q/Drk1JuYACL94MZAyALpbvOgNH3phdmLw
	 is9wdO5KzFe7PQfwEl9CqpSseuDswBngXLy5uMIhkXd6TzPPgH8fyAcyHOVbjDioqdq39
	 ph95PD99+UqGuuJjqKWBLIfF6c/ss9bOSM04SUAZY6QiBndrKTBB9U4zRG1IL7keZzQCi
	 ENLVeF6GCixrdd/FK6vQCs8EzPdKjzBvJBzfE4QSm//9w+KQt4BkEZIjUZHOBtt9Bpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796172172;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=+qmifNe+whiKhc6SYRCoQg4L89Y6Jn5/ysKe0SVmVCI=;
	b=2mkHYLC2MGPwGdnJE/t7aKa93sZ2RZqnLk9qx0rbzi4to2lyyvN0w5fkE8rZpkztQxT/
	 3OUDEXcGfinCC0jkd/3ZkBdr5/NKazFWDu0sW4a6P35Sh8g/5TWmFJ0it/zG2IiFMpjAt
	 GxJHL0kSU0FpWdNbx8K0hufPYObsGeiKCGcGvl2nMrsWWVdV6xmGgHgVY/Sd52U/LWY58
	 FKJ4zajQf+Dj/hSxD2jWnztnrhECQbEtD1FQtrwQBYNKoDZjtXCZVlMDjal9FFlyhD58x
	 i5h64Rs8p9C2fMKSjTBj+tLF2SMOYzeFgdci2eNRhH4O0IF+y8OjGsGuMXNQK1oBKHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="Hzq1MBC/";
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C8A2606A325
	for <linux-pci@vger.kernel.org>; Wed,  2 Dec 2026 00:42:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C8A2606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Hzq1MBC/
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f0e8bbc7a4so4925ad.1
        for <linux-pci@vger.kernel.org>; Tue, 01 Dec 2026 16:42:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796172171; x=1796776971; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+qmifNe+whiKhc6SYRCoQg4L89Y6Jn5/ysKe0SVmVCI=;
        b=Hzq1MBC/4iTL8s2rMmYVMTaH/tG2SLCH5pCmc+IBJ0EgtgiM0XoPm5cR8/kQxuEH2Q
         Q0NuKfPS9IZqW4bZ8fiK1rsk6K6w6fwKaw2TGmD8eRX7JghMU1QdRGhhcoH+Eb38pcc6
         +SlMg9ci5dgI9v8EZe+kbJjo3fwLK5CieBNoSKJ//xG1sSE2W2og3CAh1ICXxXYjIwZm
         oYyior19R7D9oaAQma8YVlQN7mzTPjOhnhcQR0/8fbLJ3ko6I4SNtlLcFrGKXKpGaYL2
         BB+Fw1ZJDV0IgG2jk5ig2Hg8y2Z5aTSe2j5qiTzI5jT5GN0FRtfWCFSiUUz8AEGxT9zS
         4l4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796172171; x=1796776971;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+qmifNe+whiKhc6SYRCoQg4L89Y6Jn5/ysKe0SVmVCI=;
        b=Up2mGYXaDPvhKMWykupEN5mSXepQMmehUP67bU26zuzzb4tQIDuhRbT7EsNl0l2NRF
         TgsLcNvxBbFE4gw2exs/gJx+kll/c4Jz1ingqmBmb1g7vI+YkrUKiAwvdkDuwI4K0s+P
         1XAcc+zFIK3e3QDOFM3Y8guW9p0FFCB1xE4Nbk2RYwjlG4OJdxXWK2q46V1c16n0KkGR
         LrmbodapHF4c128Vzs5Abu8ZijF36YwGaCnuF1grvjZD4rcO+8LWR0g3tnTFBZn9Bc5x
         Q2JzH7HFi4cAPZj8c6bRddnGs4NXVBaoQAFDqRJbHi9wmpq/rI93y5lJX8SUDJ1sKYbI
         hSlA==
X-Forwarded-Encrypted: i=1; AL+hErHmB+TIxWaXswJHuUsyBcm1SnLJWNfaF/9LpHv7d4+fgoAccL6Od7PCwjYgwTRi00rugYEa5ZKNl/o=@vger.kernel.org
X-Gm-Message-State: APuU4Z/wrsegVwM6VmOIkx5J6Ch11il3CHgveU8YhgtwrjglwfJdF3CW
	qom4e5wsgeMDg1m0azagtFKLQaZrBCEwMDAkr6aCqRoc6JxpTAuK0rp33h6g3rTYIQ==
X-Gm-Gg: AZFdTZdPaEYPhPoSwN43b92P8f8099ckqnPLjTI72lYhhcGbLVo73/UdxYEPOPYqdMC
	OtjX3zM8gT7rrfmmfvBIZx+oszFNZEgN1Qxiw66rpzulEb6ixn07AIPsQ02dCOtK/BA+BBQTBuX
	MLy7//jf5ISya2AdU0LcpDxe/bq8bnItyEKWiuGYCOAOZz1aHM5y1ebQD9kBQ26Ui1/YxsKrDJa
	pKIAUciMHNY34GnYXPDwJpfyQivgJXHTJChvd4otcJEwzfooclNSySfMGzuPCFiaTvHqm09P+G6
	hLOii9RS/0b+KIXlc+DRHcCQmkMjwgnm0qjk32YMpmnr8km2f6CgZZfnhSvmBtetJhsgdUVtvve
	6SMgDSFqSwPJ6BvVoBy7nu4yfOD1Y1fFCqxfBfyrYHvJrTTDpbXoxBcwt+T0mwzWMyZYG4mG41E
	x31TjDn+2MO5Ik8XtA/MZ29Wf4N+/jcDm0zrw1YIXvmIOY2BO3VcvYbDwmwMMLOD+SCrhtf3KuU
	3+UZxiBQtgojN+Q/PafBsXUNwPmUjUCqX7JNQvT12xfeYFWtitxpfmO1NgpojjdWhUscq9RdAk0
	208BWaS78v5PSrd9O10XfE2Y8Clo8OsekcRWD5IMt/6z145ORkzJnHDabUocMYIdb1kJN7ie4bL
	XmF51u3X6rDk8eg1EIJoO
X-Received: by 2002:a17:902:f705:b0:2e9:5a0b:9f3 with SMTP id d9443c01a7336-2f179e87feamr536635ad.7.1796172170958;
        Tue, 01 Dec 2026 16:42:50 -0800 (PST)
Received: from google.com (25.75.145.34.bc.googleusercontent.com. [34.145.75.25])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6d06ee37sm19897733a12.28.2026.12.01.16.42.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 16:42:49 -0800 (PST)
Date: Wed, 2 Dec 2026 00:42:47 +0000
From: Samiullah Khawaja <skhawaja@google.com>
To: Tarun Sahu <tarunsahu@google.com>
Cc: Pasha Tatashin <pasha.tatashin@soleen.com>, 
	Mike Rapoport <rppt@kernel.org>, robin.murphy@arm.com, maz@kernel.org, will@kernel.org, 
	David Matlack <dmatlack@google.com>, Alexander Graf <graf@amazon.com>, seanjc@google.com, 
	jgg@nvidia.com, loganodell@google.com, arnd@arndb.de, dwmw2@infradead.org, 
	baolu.lu@linux.intel.com, Bjorn Helgaas <bhelgaas@google.com>, oupton@kernel.org, 
	alex@shazbot.org, gle.com@google.com, pbonzini@redhat.com, 
	Andrew Morton <akpm@linux-foundation.org>, kevin.tian@intel.com, joro@8bytes.org, kvmarm@lists.linux.dev, 
	linux-pci@vger.kernel.org, Pratyush Yadav <pratyush@kernel.org>, kexec@lists.infradead.org, 
	kvm@vger.kernel.org, iommu@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	sagis@google.com, linux-arch@vger.kernel.org, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 05/19] kho: Add feature header for fine-grained ABI
 compatibility
Message-ID: <aw9YIAbHd9zpuRKM@google.com>
References: <20261110050202.529473-1-tarunsahu@google.com>
 <20261110050202.529473-6-tarunsahu@google.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Disposition: inline
In-Reply-To: <20261110050202.529473-6-tarunsahu@google.com>

On Tue, Nov 10, 2026 at 05:01:48AM +0000, Tarun Sahu wrote:
>Serialized structures in KHO and Live Update Orchestrator currently rely
>on whole-structure compatibility strings or monolithic version fields to
>validate handed-over state across kexec. Any change to a serialized
>structure, even an optional additive field, requires bumping the
>compatibility string or version number and breaks live update between
>adjacent kernels.
>
>Introduce a generic feature header (struct kho_ser_hdr) for serialized
>binary structures in include/linux/kho/abi/feature.h. Each subsystem
>groups the fields of its serialized structure under feature indices,
>starting with index 0 for base fields. When a subsystem adds a new
>capability, it appends new fields to the end of its payload structure
>under a new feature index. Retired fields are kept in place so existing
>field offsets never shift; if the type or format of a field needs to
>change, the existing field and feature are kept intact until retired and
>a new feature index with an appended field of the new type is added.
>Only when a change requires a complete break in the serialized layout or
>semantics that feature flags cannot handle, a new handler or format can
>be introduced with an incremented version number.
>
>Each feature belongs to either a required feature space or an optional
>feature space. Both spaces are numbered independently starting from 0.
>In the serialized header, required features occupy the first nr_required
>bits, followed immediately by nr_optional bits for optional features:
>
>  struct kho_ser_hdr {
>          __u32 size;
>          __u16 nr_required;
>          __u16 nr_optional;
>          __aligned_u64 flags[];
>  };
>
>A set bit indicates that the feature is present in the payload. The
>truth table for deserialization:
>
>  Source bit       Target            Action
>  Not set          -                 Accept: feature absent
>  Optional set     unknown or known  Accept: ignore or use the data

A real world example would be really helpful to understand this. What
does optional mean here? If the bit is unknown to the next kernel, how
does it decided to ignore it.

Thanks,
Sami
