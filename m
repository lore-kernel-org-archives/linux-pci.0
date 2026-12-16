Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423541;
	b=QshB4SC8sxUTsH5MmBHRkGTOdTczYJqtOLS0+gPSTGNTDSofJHxWNodRAYgnkP+LGnaC
	 hfO1SXpu9LVXzp96Z/tkAyiuPR1U4xTGA7V1gR6l6muV5onwtfG8PXbZ8HeMMfGGk2O2G
	 OzaAndpq8TSyhvvYct+ZMz16VwLyot3Lj3FJOyT7g3t9SM1NKE12EcwxGSgPiF97k0cUa
	 LbwNtJBREM/3tewp+cz/dyPfNTixSvGAqFg2NCxw+P9SOcU6Or55tGkG1seYBD11kixBT
	 E/O2iVDwfVdnN1dXqIHU4v8hpcy5QhfZLfKFBFIqbwasgMbqrdWkR5SVL3EFRfZwFsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423541;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=b9t0Cw2UkdJ4BPukJjyjenGZr7jqkKgm6BQyHlwgnMU=;
	b=qFmlsvOEpYo+LMz4mGIC5Kv4EOtWkaFEbu6263YXBm7jcE3JWYXvhH2HOK3mOYjleLOf
	 ZwKMN6fx7H0r9HBT+6EDVCYAl24v9/fNsge7LqtAe0iW1kJB1OWltxClvXWO1yRU5hjvR
	 d3i5IXcozJaxvdXLTAyLeb6zjsqMLcA0PBtdS0OXmEI4h804dJ+wyMRien2Ea+iyuB8dL
	 r3pIYsrB+P6S4V4QnrZBKVT+m0UrVf8cutkiMot9l9npyO3x4+o8NX3oHD8GfJq8kuu83
	 Vza7Kuk6gLHFahiaczwMtnQ+f/uodLY4eKElUunTOH/Kux4dH9RKT5O+DC4zNLPRN9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A+KH259v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB8F8606A321
	for <linux-pci@vger.kernel.org>; Wed, 16 Dec 2026 12:19:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A+KH259v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 548521F00936;
	Wed, 16 Dec 2026 12:19:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797423541;
	bh=b9t0Cw2UkdJ4BPukJjyjenGZr7jqkKgm6BQyHlwgnMU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=A+KH259voHRfIb8b43kS2MWe7XGodAd8vb8K8bQYiAxtf8a93IZasmx9tWq82bAmD
	 2B2EMGKoaC3i18ujGQevqdLhjDyUgi+XsW5LgdD4Qc4NZpMuTTSl1XL9njtMdvTqyD
	 9U3SMXYSsiBaEqZwDzY31HN8zOHEyBYEGv0l4cxYY+cN8UllWJvNdf69mJXghrgX5J
	 b8+WQ/Dv7ySZTcIRmKPlCRKMt5kT8HM4Ue+njTTf6KY7BcdXawG+E3y8P9zdcSDMW3
	 feeoBSdAY2WAUL7uDZijDSHXDBAM08VaDbtqlU91uPQ/qYRwYpFaU4jk9JyojD2Sft
	 tOX3Y9k6R25Lw==
Message-ID: <sashiko-outbox-273004@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/3] PCI/PM: Keep hotplug ports that can't wake from
 D3hot out of D3
Reply-To: sashiko-reviews@lists.linux.dev
To: "Aviv Bakal" <avivb@amazon.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261216120436.3025160-1-avivb@amazon.com>
References: <20261216120436.3025160-1-avivb@amazon.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 12:19:00 +0000

Sashiko has finished reviewing this 3-patch series:

- Patches 1 and 3: no issues found.
- Patch 2 ("PCI/PM: Let EARLY fixups mark PME from D3hot/D3cold..."): 2
  potential issues (1 Medium, 1 Low)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216120436.3025=
160-1-avivb@amazon.com
