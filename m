Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797458725;
	b=broQdTf4qbOtjTI/VJWD29o1dTco0B82Mxa9Oj0VrSwGKa2jshPTkKfbBwrlU466NATd
	 d9oWsmZxDD8uWRLBWCNLHDORWhCrS1DzSOBCk4ze9qvNnxK8CSRwdTWVkAC1RXE4gfipf
	 V7AY9DRQxx0L5FQ2Tnq30x96Qoglbb7XPwbWh0zR49xad3fzS8SqBRdacWbzini/6Y+VY
	 b9prrZ/xbGoG9xw8atXyizHRxl/tBcXm98X6v0MEkvcOoehVhDKjh9okFZ0JUjsxqFTns
	 /9rmaDceVIc2HkUd0F791+zJMOXIcEti53fpDpb6DFNaHnNINPTSKAOtTVyBfgo88DQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797458725;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=00g1Gg94t4LYhUN3JAEes16EuUhnZfWCcPFpJbNHfhM=;
	b=DDAuevTf/Yyh1jhiASq8nDhm4y9Wi3Wnesh3JPVmNiHhwu48P7PyfqbrYHiQvZvuPDjD
	 wlzza8CsDqR81jdbOr0mM12fS6XNR6ZRSmIV76vrt5AOZ19GC8PZ6NmxrSeGRG7ibDI1R
	 58Ttj+iuqROBrEqmVvxw6d6IE4wu5nCtILeJFohjOyNRVeEo4xetvdHM4D0TvgUrav/v7
	 dg3+mbiaD5l9cEMJ1SvhFevwkRHSWu6slw+LElcbsoy8kF89Upf+TqEY0dy5CKYJw4YOy
	 cOphImeX80DtUODJKFuA8UtVwaypK9RakjARzIIdxSznWYk4FJvV9WCKbaxJ+iRnK5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TKFYlSBC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FDE7606A31D;
	Wed, 16 Dec 2026 22:05:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TKFYlSBC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A5841F00936;
	Wed, 16 Dec 2026 22:05:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797458725;
	bh=00g1Gg94t4LYhUN3JAEes16EuUhnZfWCcPFpJbNHfhM=;
	h=Date:From:To:Cc:Subject:In-Reply-To;
	b=TKFYlSBCaYQGupykS7epWB5gmU8ixHQqp2titFWIJ3G0UwxVkOxnPvo98qOucWKv6
	 2CIfqr/JhwF+PL8GLMLlV0sFTCVxzS8/lscNp+P8FZl8UHJtPfuiUv+cv7+KYNEZF1
	 g/gAHgCQOg57gaW0YWLHP4s01IGovPzJ7Vlgmd8EfGkR63ShZP9J+Oe8BQHA2/gCO3
	 awqnviY6MbRxxuL2MarfedFKf5OzMh7rmvPCT5Eq+5oYdMWt7wgqzX8JkiltkphAiQ
	 4bDJAnJhK0DLgn5h5lCbRxz+DS69s2GjnesgjdnJIpBWQFZmwG+3uk5gsbAet4jJyB
	 WWdeYH9RfpP4g==
Date: Wed, 16 Dec 2026 16:05:23 -0600
From: Bjorn Helgaas <helgaas@kernel.org>
To: Shawn Lin <shawn.lin@rock-chips.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>,
	Manivannan Sadhasivam <mani@kernel.org>, linux-pci@vger.kernel.org,
	imx@lists.linux.dev, linuxppc-dev@lists.ozlabs.org,
	linux-rockchip@lists.infradead.org, linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH] PCI: dwc: Check the pme_turn_off callback return value
Message-ID: <20261216220523.GA2712664@bhelgaas>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261111041821.2259326-1-shawn.lin@rock-chips.com>

On Wed, Nov 11, 2026 at 12:18:21PM +0800, Shawn Lin wrote:
> dw_pcie_suspend_noirq() invokes the optional host ->pme_turn_off()
> callback but ignores its result, so a platform that fails to send
> PME_Turn_Off still has the link brought down as if the handshake had
> completed.
> 
> Turn the callback into an int returning function and propagate its
> error from dw_pcie_suspend_noirq(), matching how the generic
> dw_pcie_pme_turn_off() path is already handled.
> ...

I think these can be simplified slightly:

> +static int ls_pcie_send_turnoff_msg(struct dw_pcie_rp *pp)
> ...
> -	if (ret)
> +	if (ret) {
>  		dev_err(pcie->pci->dev, "PME_Turn_off timeout\n");
> +		return ret;
> +	}
> +
> +	return 0;
>  }

  if (ret)
    dev_err(pcie->pci->dev, "PME_Turn_off timeout\n");

  return ret;

> +static int rockchip_pcie_pme_turn_off(struct dw_pcie_rp *pp)
>  {
> ...
> -	if (ret)
> +	if (ret) {
>  		dev_err(dev, "Failed to get ready to enter L23 message\n");
> +		ret = 0;
> +	}
> +
> +	return ret;
>  }

  if (ret)
    dev_err(pcie->pci->dev, "PME_Turn_off timeout\n");

  return ret;
