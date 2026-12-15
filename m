Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338281;
	b=YaJSMjqXHRFTQKSZGkQza0XkzJenmhyB/OgVdYt2Gst+f7NYguisDg5K2dGGXDEecw1c
	 BxzynOqaveMuloguyFmGScr9lleXf2Ua6DwdyCXsrYK5nqgJFWnN0EILPhyGdlaw17ZeO
	 QaoINju7oK5cHxZsiGU0NjLKWaYvgXK9iJuP/YPPmMA3Q6lqjHh5xILxGfBBzf4DS9YMH
	 F9U5rG81U0UtdKAhryYjOpxS6uOEg3tQjURe8OVd77oM5GLNqYc5eDIEWihQKFGzcmexM
	 RVG2+3VoKpE3SpwKiss04eTuWidBlv9Z/wzooBNZBzUPmWwTs4LD/DFIcgdEmyr2ETQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338281;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=87F0eROnudJhVaA6jwSXEpTfXanfKIDIA1WgBiId3wY=;
	b=KpBVYYcC5aoNTFxekRn7DUtSr17hDpNOkXtmB+LRkRVQeYESXQRuNn5qRS+LVeFGm7Gs
	 uYt2TZsqv0yclXdf4Dm3aK5tCJwVqbvrt3Sceit67mQG9y4DCSSNpxi4SvKfPUJa9lZhD
	 S3uovhcKd68KTrjIHMX6wDMp1rWKqWrALYsZlWvmA/XfGS+XFrvm79Ppz9W/j/8UkZ1+k
	 KAmhncwEP+doQLXzU2UntnQi0JuYiSoRPIkiP2OA9JJsd9dGR+R8FM1mNoBCn6O4dcL5M
	 mcz6NikmFdB9HDRit+SzyoVBRu0g2DHMSt+2BUByw1Bdzj2pY/e1HJ/RnagmFkaD8wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J+aW7Xz5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5C57606A32E;
	Tue, 15 Dec 2026 12:38:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J+aW7Xz5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E1B61F0156A;
	Tue, 15 Dec 2026 12:37:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797338281;
	bh=87F0eROnudJhVaA6jwSXEpTfXanfKIDIA1WgBiId3wY=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=J+aW7Xz5YyYi7CEWJK1XapkhuRPGEC7N057kmc65nmkbiiPf3cYtcGc1/SFyzoXdn
	 aY+t12vmbBWOdrRncaSUywxdhbp9uXu75LAUDW8xxUpPpSzeVwrFkryi8k169b4+ag
	 WWVjSYsAc4LcZz0aZ/9DxW5Vjaojv7eDnHPVsG0frsxeyDUfF+UlqbnDvBMHXGpDwo
	 Yj79DG64A9vVsSO4iFJ43KcJSxRNgBncuwytE0zgFIa4oDHl4QpNIuIfodMrss+nr/
	 3AP1ODvsXhDzY2tf+1c3B2aEyWl1gq3TgpnDQneVSn2lpPJfzJxjrsnwmD3+w9XQ0O
	 5HhW6A1TzYnsg==
From: Vinod Koul <vkoul@kernel.org>
To: mani@kernel.org, frank.li@kernel.org, den@valinux.co.jp, 
 Devendra K Verma <devverma@amd.com>
Cc: dmaengine@vger.kernel.org, linux-pci@vger.kernel.org, 
 linux-kernel@vger.kernel.org, michal.simek@amd.com
In-Reply-To: <20261104082302.3819409-1-devverma@amd.com>
References: <20261104082302.3819409-1-devverma@amd.com>
Subject: Re: [PATCH RESEND v3 0/2] Macro Ordering and Typo Correction
Message-Id: <179733827861.276377.13573508984850962734.b4-ty@kernel.org>
Date: Tue, 15 Dec 2026 18:07:58 +0530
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
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.3


On Wed, 04 Nov 2026 13:53:00 +0530, Devendra K Verma wrote:
> These are minor and cosmetic changes with no functional changes.
> 
> o If the macros declaring the bit positions of a register
>   are in order then it provides a good view. Corrected
>   the ordering for one such bit-fields.
> o Corrected the typo under the IP related data struct to
>   have the correct name under respective IP structs.
> 
> [...]

Applied, thanks!

[1/2] dmaengine: dw-edma: Sort Register Field Macros by Bit Position
      commit: 1c5ec9f9f3fd6d920886f5de1e211f2b713ee5c0
[2/2] dmaengine: dw-edma: correct IP name in xilinx_cpm6_dma_data comment
      commit: 88c348f13fb9f7cb57336f2dd5cd4d6670f47baf

Best regards,
-- 
~Vinod


