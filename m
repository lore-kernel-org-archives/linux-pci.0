Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796855317;
	b=vTz4ptkIekPejWh2J6DLi0FIywnPKoxr25SCOn2fBXYNyAAM6a7g9SxVZ3+g4VjgA+IF
	 mo+BzaUOyzUoTRcQenlV069fTQ0G9vxgY8tRBX4Bffc9AZam7xeQze1Yx58fHm89l6Piy
	 oeFEwQerPjZhNiZ/Z3ozbebepkSseap8vEPaHqJ9cRwsTC054tFeh0blHxuOFDx19Oq93
	 uJH5rHYIFDbNJjzCI/ixqOgvuJHAQQeWWeTE8SGp8VC0AISgG3Ab7AR7fMeIGdVM4D52R
	 y1LLDPyTK3XrLjPrKNwxaBxM12iY7jSJHSiDw+9k+PWrP8VIJYAHPLby3aHvZS5B1xA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796855317;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OiTzNXY0Fuz4qNalEI05JDi6EbzoTEstNJ5PaBnHWeU=;
	b=wZ0yn+iDINNlbppQ5aOreROSrjON8cXqjWY3LIiolzZtmmxKc13m3Fz/6M0b3UOp7llX
	 NSryxHAXhaQmtqFcWt/6Z7lgaETNYOrcD7o59n1co3p2AvCmVP1d2CvBYAGf8JsVifhOm
	 y/ER/j+eEKo43Dl6J68JVvBijTbTrNDe4DGBwxwmamuMUC0xECsnvfYVyfzXhmzK+8GQu
	 LHLbQZrX5I1l+oOb7LjqgJL/Y57vpe50fuSmmAbXy+40Bpf6IH7b2RJwP+wa0OQvjCGIu
	 Y7WjLdn173g/8S5kiZBoOR2w+VoaXl8eBGSGJ2mv0xM5Z+Cua4nw1kCW5pNvYmx8rzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WuJ8b+Xe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68C92606A31A
	for <linux-pci@vger.kernel.org>; Wed,  9 Dec 2026 22:28:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WuJ8b+Xe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 26D481F0092B;
	Wed,  9 Dec 2026 22:28:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796855317;
	bh=OiTzNXY0Fuz4qNalEI05JDi6EbzoTEstNJ5PaBnHWeU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WuJ8b+XeoPQUJsjiNhHDdIpH81iwKXJf67G0E9UWL9vCSkJzuo3B9tYnYIreLC1ZV
	 OWciGNBgkFE2FqiVG9+ZkD8fCbijDtae1SGLr0SyWIYt6jJxS5gaxLk5zGh/L88ZOn
	 7hPrrC513GZJR1LcwsdpCP+xQa3Fl6CJhHEGFOOa+PzAmVtmULA9+q3HsTaI60UKmI
	 OYGOPF+pL5TtxbOmUeIbKEtCoCR9WJ59y5OzWjLJ8FyjGEIx0oYJ7sagiT1eIndo0+
	 wla4CU1cpJ0/T3f5o6U80YI0l+c0g8dN1/FVudLRjlS0TmTiHjSur4jxEQPqFpEuHH
	 CMzBUC96m/JKA==
Message-ID: <sashiko-outbox-259796@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] PCI: Limit MRRS of devices that can't match their
 upstream MPS
Reply-To: sashiko-reviews@lists.linux.dev
To: "Niklas Cassel" <cassel@kernel.org>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261209221400.3997277-2-cassel@kernel.org>
References: <20261209221400.3997277-2-cassel@kernel.org>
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
Date: Wed, 09 Dec 2026 22:28:36 +0000

> When pci_configure_mps() can't program a device to the Max_Payload_Size
> (MPS) of its upstream bridge, the device is left with a smaller MPS than
> the ports above it, and pci_configure_mps() only warns. This happens
> when the Max_Payload_Size Supported (MPSS) of the device is smaller than
> the MPS of the bridge, and the hierarchy can't be lowered because
> endpoints below the same Root Port are already in use. If the device is
> a Switch Upstream Port, the ports and devices below it are then set to
> its smaller MPS as well.
>=20
> Such a device never sends a TLP larger than the ports above it accept,
> but it may receive one: the Completer of a Memory Read it issues may
> return Completions up to the Completer's own MPS, which the device
> treats as Malformed. If the device is a Switch Upstream Port, it
> receives such Completions for the Memory Reads of every device below
> it, since Switches don't split TLPs. CPU writes to a device are
> [ ... ]
> device sends to it directly (peer-to-peer DMA) can still be larger than
> its MPS; only pci=3Dpcie_bus_peer2peer, which sets every device to 128
> bytes, avoids those.
>=20
> Signed-off-by: Niklas Cassel <cassel@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209221400.3997=
277-2-cassel@kernel.org?part=3D1
