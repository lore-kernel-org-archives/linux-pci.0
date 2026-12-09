Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837580;
	b=QJfXkdQbVzlYBBReBlNZSYojcomd3uzKJadaw4wa8ZThICc20wRl4R0S1GSHz5x3BFvd
	 CpbeGo2UxApzBLuS1gv8Pn7N5RlPuBN+9Kwo7QVRVg1Oy1N3oaUT6Lf3SI1xzDfNW/nzS
	 tC0mwZIJi3sFsMzimhHZ0P3WzyDCxSsSbc+1i0cbG8H7Ns3q0qXobwgNlhP2lfUomu7F7
	 Egwl8hMxZyO52enUUZUuRp2ZGRvD2aQzSJA0Bkwes0hpfXqIYK0Pwsj50ULHtjXnjFKNC
	 dIAgogvceAlVU09ZAj7GDw6wskXOyafXhCZY2jLbUlBaIutwztfErvGQVg4XZlWNNmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837580;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=79KKOzYlx0NL9FSUJgywC/hfUvZWSFdvqYDpnR3g4no=;
	b=cijhhXPr5+HVYVFvJUTOxUbFp68dEAEhnQx6yrKeoE+c4eMzN+WGGFrCfUAhTzbfYgVQ
	 UXSHW4+uFuY/nqUpSb1mDj92hgKWBWYBr68e7WMxM8fAiB+wqyRwt2XtIXTQP+Sqor8dP
	 UdoD44ledDT6V1XXCnhQxvrl5/OdSwOiE+lQ2qStpqdVGQ+HO3+aGzvAO9YKIVjbNzfg0
	 3IwV57Kn4ZCGJnFefI/a2Z78ZQvC5goH8f0TKM5QUDK87Qd8MA/sa35VzP0nOHaXCp7+n
	 jPyEhsuZ5XOnUCMxI9j1nIb0OXh3WcxDQT571e/B0VkeOBDM7iThIaIGHJIadDqXtiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AVgRBZ1t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F87F606A688;
	Wed,  9 Dec 2026 17:33:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AVgRBZ1t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2808A1F0092B;
	Wed,  9 Dec 2026 17:32:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796837580;
	bh=79KKOzYlx0NL9FSUJgywC/hfUvZWSFdvqYDpnR3g4no=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=AVgRBZ1tpr0TxOstEzhD98H7oTjY4P4SvE8vm/KQfX4zXRl+wtq/bdGPwdcGSR8za
	 UZ3iE5IH4cJ9djkhSRMTuVveZsuLugpMFpC7xeRtVZQzmVtkArYnjzimBY61TGynk0
	 UKfqt5INLPZYj3iz+7lFQ19YnTOhAhZdWqaaLLqwHpAmM3E0lkCSXishzoBSd+c/uV
	 66bTssyYW6wY1jhCbCi1E6uP3T419eEe44aGOMX/X6A/jj9FOOxjvhqEqnCo/ZlWbj
	 uzCORFZ/GSvIZ2DGbzyG5llBdcpT3oLN55JmQhwdD0oX9SKdktTguyEwNWT628qNHy
	 Q5+vP0ziZ6v6Q==
From: Manivannan Sadhasivam <mani@kernel.org>
To: Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, Ian Rogers <irogers@google.com>
Cc: Rob Herring <robh@kernel.org>, Nathan Chancellor <nathan@kernel.org>, 
 linux-pci@vger.kernel.org, llvm@lists.linux.dev, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261203171642.440891-1-irogers@google.com>
References: <20261203171642.440891-1-irogers@google.com>
Subject: Re: [PATCH 0/2] PCI: endpoint: Set .owner = THIS_MODULE in struct
 pci_epc_ops
Message-Id: <179683757671.687727.12591842166744585358.b4-ty@b4>
Date: Wed, 09 Dec 2026 23:02:56 +0530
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


On Thu, 03 Dec 2026 09:16:39 -0800, Ian Rogers wrote:
> pci_epc_get() / pci_epc_put() reference count epc->ops->owner, while
> none of the four struct pci_epc_ops definitions under
> drivers/pci/controller/ initialize .owner:
> 
>   1. pcie-cadence-ep (tristate CONFIG_PCIE_CADENCE_EP) - fixes missing
>      module pinning when built as a module (has Fixes tag).
>   2. pcie-designware-ep, pcie-rcar-ep, and pcie-rockchip-ep (currently
>      bool) - initialized for consistency and to prepare for annotating
>      pci_epc_ops::owner with __must_init.
> 
> [...]

Applied, thanks!

[1/2] PCI: cadence: Set .owner = THIS_MODULE in cdns_pcie_epc_ops
      commit: 1b0c814bf2c579ba2231281b81a4da4f15d57421
[2/2] PCI: endpoint: Set .owner = THIS_MODULE in remaining pci_epc_ops
      commit: 3acea48585839409483d4ba245da85259aa31d61

Best regards,
-- 
மணிவண்ணன் சதாசிவம்


