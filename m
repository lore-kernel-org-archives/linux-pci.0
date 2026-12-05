Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796444349;
	b=s0lzvAmHiILc3aUVh78kzCysL4Dw7GFLrmHNoCYR0EeBLOVgOq9qqIewvDfI10yaXM3O
	 qJFSXbOyQIh25SUlXFYFX69R445C3CV58kVzp1fSx19kgmUXC50AZo4HJOWvkN7pmiEqL
	 LltZ82tSohWGPQN2z3hU1Zv+ZBne4/hdP9lvYGpCWFro0XQH5J7EJVmOfEiroVxd7fibW
	 ssGFFfpDRR1WWN6XH3VZ63uoqSt4/Elt8epJF030QrxjjWQNoZi0HBFUsmLwGYbxgUlxs
	 rjC81nAlOrnG3Iae7y1sILvU2IRHj0HUMkT9AnAX7/9HHIG0yymeFEHYM2TzRDHwR9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796444349;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=luMDzcqHm6GoCZhSI8aNyEEfn2r+Z7xJMrs+8SzFAH8=;
	b=4g2n8npM+H9xJzL8xgSIUfGKNVgioeeZfmNIkvXOWkSl21TP8xybo2it+7DoNV6eRm8r
	 07EWPX2oForU9CbrsBA2x5B+qPSl35EejOz3mr7jyvl6YwmnDRsYm/XlHmvHl8IqO+g2l
	 lgTfRXA7kWmPDHlsIe7+S8lzcFXMe9FFf4i5gtnrJBGjJG5977GuV1Ne/THmrRc/TH+dc
	 /adm7uwOnljXLx5cNtFkDiSs0I7FdisRa2bMKuDBQDpCu0XgQNSddHOVGk5+KiQc0fhnh
	 /MOyFEYV+t4fwQ1rlAs6Im4G2waAl7sKJEg82m7dJZr/AUmzwCkVDZEwtW+1lpSiUag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AItg4tBv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDE46606A686
	for <linux-pci@vger.kernel.org>; Sat,  5 Dec 2026 04:19:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AItg4tBv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8FA4F1F00936;
	Sat,  5 Dec 2026 04:19:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796444349;
	bh=luMDzcqHm6GoCZhSI8aNyEEfn2r+Z7xJMrs+8SzFAH8=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=AItg4tBvlLXKwsR9Wr08wkKtLkqjq0tk7ijU1W+OfXPWHS90ar97x7+WMTPGAjlNs
	 dx9tGOXSkE27Hr6oLXbxEEyJcy15td/26nYF7gRQxvqmDsPuCdRNDI6cWf3kaX2M8a
	 3FYCFOyItOXN5TSMGsXXDJDp7UIzlheRmHqcy7Es4nvXTlLdPEJBSC8PSYCcoqIDAg
	 E/zXXSefPSoIFpDeSMdtoQHI8DKBe6vrWYGJUgT22KexS0reXca3so5fITuDjLmg/S
	 Qkqy2o2XKfwBmZrnWbS+5UP/+jcVxY8fchqnWZHbIqpiwTQcNsPpJaxmTe5ETVC47e
	 gwpwi/RvEkCwg==
Message-ID: <sashiko-outbox-251067@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 0/4] Rust VFIO PCI support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Simon Song" <xinmengs@nvidia.com>, linux-pci@vger.kernel.org
In-Reply-To: <20261204041727.4021092-1-xinmengs@nvidia.com>
References: <20261204041727.4021092-1-xinmengs@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 04:19:09 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 4-patch series:

- Patches 1 and 3: no issues found.
- Patch 2 ("rust: vfio: add common VFIO device handling"): 3 potential
  issues (3 Low)
- Patch 4 ("rust: vfio: add PCI variant driver abstractions"): 2
  potential issues (2 Low)

Detailed reviews have been sent as separate replies to patches 2 and 4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204041727.4021=
092-1-xinmengs@nvidia.com
