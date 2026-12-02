Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796246728;
	b=syV9UsO+IrJnicKLNo3GvqYJg/A6HstpgPWpJQy3eUi1JElFRresR7rK4X63lIyCxFnr
	 6GY7ixOoCg6ODEdPSats9hmjHd531JExx0/PwOJvIIoSZac80AhblgZYdyzhyvbkrZXnu
	 C+axZKANizaGWSjZPNkeArb8PXuHbVlGo5l3UwR+Cw1tvloVHLkX9vFz3s8nJMphg284u
	 BEYq94RCbFY6YopLxaYpnXSllZlve35X1KeEZRc2ZeIqHTtZYFr2BdpKhpGvXLEXCUc5O
	 Q3bVPrH+5rIwW7PWdGLEM5ze5Bo6Me7u2wPaqKiHZPfZfU/uvxeelzOcUL8s7Bd7gwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796246728;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Aizt0bhuRRNlDq4dvOYSmiUSS4PAWAsfUgA2NwAEBRI=;
	b=BXGWpyKWl7LQuQh3hHN83+i9IQZfyJvlRXKcToP0eadUgAoDnjnFqZGk8kcqH9CxxuQX
	 AVX7WZGwNkROqf9DQnhwIg3iowrfJfmB9HfcUKf7ty3DPn+NNvl56nBkLSkosqLeLDOj6
	 deDD2OqMvVsniac/5w0H0VfJ5R+uLfHkre3Xvh2lsPNvKinc0MESU2721a1aCwlljXCle
	 BSGDo7AB8eb1C35NW9eHS2/PZsjPWPxy0FBZM7zoG4YL0HPyAg7F410AnOzm6tLN1Q+4Z
	 eO9cm0sPw+AxXavVoyA7f3jQ3AQmBWVZj0BV5HOnJUIaeaBmcaPLYNqV8ubygxsFAVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZJC3Lbsx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67680606A32C
	for <linux-pci@vger.kernel.org>; Wed,  2 Dec 2026 21:25:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZJC3Lbsx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8CEC11F00897;
	Wed,  2 Dec 2026 21:25:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796246727;
	bh=Aizt0bhuRRNlDq4dvOYSmiUSS4PAWAsfUgA2NwAEBRI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZJC3LbsxMqbNYlWtjoVVjZLilPP1K/vp12mgyKAmwXQord4h1CA3XPuttjLVXbnVa
	 gg9jw9WJJsjfDVb4UExMD/ifz1nc7IATBHI8wWuIEDzc7DO49Jw9cVKKHFdc11mbde
	 vmwMmBwhnr+rpgmzM0ODP6A2Q6RKrmvMArQEyTx3yPqzixLMd32iqCrn8wzRAxlsan
	 nKaxXyN4U0Z+XuH4DN+nZicU5xx+HmOREprL5NZ2hrB4PyfLuBQgUOyohNa9XJZzSY
	 eXkCG8lDKnKkkPd75Ll0Zp2+egRfSpdIlBcv0UVRCFV7phM9n+31AccDz/p/o2y8BB
	 lUoeZ+GruPddg==
Message-ID: <sashiko-outbox-246642@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCHv4 2/3] PCI/MSI: Add
 pci_msix_write_vector_ctrl_and_flush()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Keith Busch" <kbusch@meta.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261202211611.1523977-3-kbusch@meta.com>
References: <20261202211611.1523977-1-kbusch@meta.com>
 <20261202211611.1523977-3-kbusch@meta.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 21:25:27 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

> From: Keith Busch <kbusch@kernel.org>
>=20
> pci_msix_mask() open codes an offline check and a flushing read around
> pci_msix_write_vector_ctrl(). Move both into a helper so the mask path
> reads as a single flushed write. No functional change.
>=20
> Suggested-by: Thomas Gleixner <tglx@kernel.org>
> Signed-off-by: Keith Busch <kbusch@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202211611.1523=
977-3-kbusch@meta.com?part=3D1
