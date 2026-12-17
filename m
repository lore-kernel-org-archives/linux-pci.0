Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797515864;
	b=UzM+/z5330SppXbtFRdOkIxKOdNWfInP+FtRI9EOr/YMNUy8jvkLlPWW9tfDNeyB/Mrt
	 qBn7Pko4F0VvvIUtjg/DrWjqXYEyBOZnsZbuJbqWxbMP6aZXAiavCcLb0tWNMkXhgoqGP
	 2WLwBg6jg/CbZ4/cjhu+qE+8+K0RipmaVqP6vd+TGVbapzA3wrS9v8pZEjTjqJomxIuZo
	 iuRzp7mwxQM03WlrJ1GvKiR0zbXaPT90up6cTTigHHSJBu0g8TvsR7fqr9uYqJwd74G4+
	 TfPAiEgv/NiVo3NytiMjHMxUF7yFA46YlyIO4uzS0B8gej7G6u/4lnfF6vH3IJACo8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515864;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=uoahw8jYjHDmsa6WOGbo/BRqF1uMvNEE25UZZHxevBA=;
	b=2W8HdmnV2wvahYwEbGMEmpKgioXL8KL679unR8JzjK1Y+nL8gddDLp6f5/vy+HehWfB6
	 zT4he1/n28UDiuIgna3+6vlKGIL7eQhdOYQfGEqtD777rzrzAn3lGUsAju1FqjFABGwaY
	 QrAWFU8ARd6PGSbbUvf3o1DT/oTE4Svp6S0RdHyiYWyz0R+7LlXX4phgLmVQ+pmp8otui
	 Mhmz7kzUv5OzUBfX7GpDyVsZRHvyARYNBDAEzlzAvsuHoAL6jyZ7gpgdOoOst383om5qb
	 HHZ47F9+KP30mpK4Tw5vVVlehaupEqWUL2kgxiodtexAvbu48oX5EVT7kKLwDVZQ9YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="U9UZX/dc";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7199F606A33E;
	Thu, 17 Dec 2026 13:57:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U9UZX/dc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B5E41F00936;
	Thu, 17 Dec 2026 13:57:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797515864;
	bh=uoahw8jYjHDmsa6WOGbo/BRqF1uMvNEE25UZZHxevBA=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=U9UZX/dcM40dRabraq65BYuvSZife4lzqw62UTwEWg4wUYG0Auf3ipQniA+CPnWbX
	 hHtS2l/6wZVy15R4lzNkiQM0AUxOwHlmaRhKD/FTeSpo/AlzkAWNBm21DzMbkF84oM
	 04S4RzGPk+irwSDCXatwaeJ75VJTUH1BDE05lP8qQJVKn5fuYS9tHZV9+qfJ4fZBNH
	 NCOVufjLXoIxoYnVkKpf1a4x9OwN0s2IcQosQynx1CbQIm1wevmmzEpHBrJp0Ufylr
	 rBzIbmWiY6Rlg1ZtDMyXrqVQcUyXCyJx2HBW9rFnV/nTJsdT/Zl8qUAVV/JW8nZWHo
	 olqT2bezxX1+Q==
From: Manivannan Sadhasivam <mani@kernel.org>
To: Jingoo Han <jingoohan1@gmail.com>, 
 Felipe Infante de Castro <felipe.infante.de.castro@gmail.com>
Cc: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, kwilczynski@kernel.org, 
 Bjorn Helgaas <bhelgaas@google.com>, Rob Herring <robh@kernel.org>, 
 linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261210145748.321976-1-felipe.infante.de.castro@gmail.com>
References: <20261210145748.321976-1-felipe.infante.de.castro@gmail.com>
Subject: Re: [PATCH v3] PCI: dwc: Skip the empty CFG1 window for a two-bus
 ECAM range
Message-Id: <179751586096.107694.5043442817202697179.b4-ty@b4>
Date: Thu, 17 Dec 2026 19:27:40 +0530
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.16.0


On Thu, 10 Dec 2026 09:57:48 -0500, Felipe Infante de Castro wrote:
> With the iATU-based ECAM mechanism and a host bus resource of [bus 00-01]
> (bus-range = <0 1> in a device tree), dw_pcie_config_ecam_iatu() programs
> the CFG0 window for bus 1 and then requests a CFG1 window of zero bytes:
> 
>   atu.size = (SZ_1M * bus_range_max) - SZ_2M;
> 
> dw_pcie_prog_outbound_atu() rejects a zero-size window with -EINVAL, the
> error propagates through dw_pcie_host_init() and the host bridge is never
> registered.
> 
> [...]

Applied, thanks!

[1/1] PCI: dwc: Skip the empty CFG1 window for a two-bus ECAM range
      commit: a4d41e1e4aad5b2d08ab67e2437f70c373a0d996

Best regards,
-- 
மணிவண்ணன் சதாசிவம்


