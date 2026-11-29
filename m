Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795969596;
	b=v/f0AuCB6fmAp6QTTmkhzOSAUGPJIm2iwS31HRvthBjE0D5D1y5U+zERsB8ioIyGQBWA
	 BM8lJ9q0nHHwY3Uc9S9H5lgd+WXAYbnQ6xoxZPCkmw9yfO+u8CJppnFzzvwECBlztabkS
	 6SfHy8bfGC7EFghd+2UXTEBh0ihL83Tz/53XX76NO+QGDV2Y4l1Fbr7/luOA414Ig5CEX
	 Y6UDnPGrcOKBH/mpUOzYS+UBBhUu2P+BeFil1qZdGac6P+EYZzDBicedU8B6orKDgdNV5
	 2dVkBIYW+VqG8JDJZ3oTIUj+9OKDXFbmgoNoD/SyCxRtdPABNiqO+RgaL7AjuQvx77Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795969596;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=kY7bpIzxFxTZAO4yrmRvi1P7m1HiPrIOoxxa/uVHOnw=;
	b=wj+ro4ung4PzUrhzGDihIY4InZQ4GUFWDpsp1g2PBIJEe4ad64HiqPgORtC8ywTYdEzu
	 J+I+qPzXfSdc94CqFJELQch7k+0RTWyRhrwqMOdd8MT4MB1sVcdziwmuijkmvaV2kSkhR
	 Cqp8hrUpuG+DMQu0XljD09yccyyAzC5YkvVy3b2wSRcOZyEwOPQKZQ4tFcyyaOgyYp/68
	 kMFEemoBHMeqz7b1pKHWF1twdmWpcCuaWwRKxs58V7yZKgUzdZ+PxPZrH73xSN7Fa1j5v
	 o3HOOi0duvty/r1QKMlryzI3ia3jOrZC+K4X+eRbBhQnF7WAb1X5BqqUVH63bx1/Atg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HWlpFnfJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5670E606A323;
	Sun, 29 Nov 2026 16:26:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HWlpFnfJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED3801F000C1;
	Sun, 29 Nov 2026 16:26:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795969596;
	bh=kY7bpIzxFxTZAO4yrmRvi1P7m1HiPrIOoxxa/uVHOnw=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=HWlpFnfJm8M/tzxEGjyM7IHC5BOTrhyuU+UxocBn5sc629h/FiQwwsP6HJiBgl8qe
	 3oBuchykb11VfXVv8w44VAFA5SlkOggCxOsd3N3WD0WFq5esnxBusCuWLFBK3f9dXG
	 oYaSMNh8dJi0f/xq3BhJb/nNFKYueZnZpblrKIaSUMpZ8TPzSxh0EeDWjfTTuC+ySc
	 mHInQfcXYw9/VcrDlzvLRjDd7OF83o2WopwZ3gK+KfCyDUo9/anIPyVAVM4IAnxBKE
	 XB3ZgANpwGqcYtwxo2I6nc1Ez1oRIFKumkTttcJpF+k49iWHxPrbW/3GJ+E8XcXLVr
	 +oXul2cPHytIg==
From: Manivannan Sadhasivam <mani@kernel.org>
To: jdmason@kudzu.us, dave.jiang@intel.com, 
 Chengyu Liu <lui2012qwq@gmail.com>
Cc: linux-pci@vger.kernel.org, linux-ntb@googlegroups.com, 
 stable@vger.kernel.org
In-Reply-To: <20261103161622.1597925-1-lui2012qwq@gmail.com>
References: <20261103161622.1597925-1-lui2012qwq@gmail.com>
Subject: Re: [PATCH] PCI: endpoint: pci-epf-ntb: cancel cmd_handler
 synchronously on cleanup
Message-Id: <179596959355.39653.732703424572046235.b4-ty@b4>
Date: Sun, 29 Nov 2026 21:56:33 +0530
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


On Wed, 04 Nov 2026 00:16:22 +0800, Chengyu Liu wrote:
> epf_ntb_cmd_handler() re-arms itself unconditionally every 5ms at
> reset_handler, with no guard at all.  epf_ntb_epc_cleanup_interface()
> uses cancel_delayed_work(), which cannot stop a running callback: if
> the cleanup (configfs unbind) happens while the handler is mid-flight,
> the handler re-arms, and the delayed work fires after the devm-managed
> ntb_epc - and the devm_ioremap'd ntb_epc->reg it dereferences - have
> been released.  Use-after-free.
> 
> [...]

Applied, thanks!

[1/1] PCI: endpoint: pci-epf-ntb: cancel cmd_handler synchronously on cleanup
      commit: 65c9deb462ad748759b838fca53bbc14e36bb731

Best regards,
-- 
மணிவண்ணன் சதாசிவம்


