Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338306;
	b=X6yYl+OtN5vPqn2aKffYELzzgyy7i0QY4+3zahsQRWldrrfgsL0O3+Lch6fM6WvKpXBh
	 zkLmjAXM1i/2Llxs+9fdOgGxLANk8P0m4m6NJOfsEnYGgwkOEaFY7116yOHDL0dG2TV4F
	 cLIVjqxX0ARqeAws1PKn7olOmqet5GYc08BuqYMz+fSP1jAQmRm6NVN3jiRmNDUsjHCOt
	 b8yXkBygrUcEYh2MEY+WeIlttuCpy+79r7+cQgidxPYnZqhloexrF5hRbtJ30A310s8MF
	 y2NcQRVGX7GV3LDmaUX6eq2kPY/rIIiim57euafPYmu5ZUR2zT6WWrfLtRiMHWbdrJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338306;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=v/xmF+4dYhfLdfWEV21GLCMnOm8XWRB0hDwHl6+Q2H8=;
	b=0mGqs99LG3vO5fM3Z896hPMzNP4KRSFvyPDG0qnxPGJobvPMbla/jr92RF93x1myVmSt
	 tg7I8+Ebo81HpRAoOnTqo3E1Zx2x7LtwTmodFaEcA3VPEQMkqjAep8gmv28Uh5jvvDWzQ
	 Q6JO8pjd1hP9HmNITOA1VTF4TwsdDJW3zBCVFfpTJgdIl+mwNdJjCgkMun1sYm72yCJog
	 Hyb3FNSViNx0h7CVuIPlLfNxJoPppQzeRJVO5AFX2LZTiiwnNC5LPP2yRq4jJKEObOqO7
	 8v/mmypIpjUEeeVUTb537oVLNHo8HPXNGl4CRebAeIFcTv8e2CB3zn1ez+jlFTDccHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=epyV5gci;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CCC6606A31D;
	Tue, 15 Dec 2026 12:38:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=epyV5gci
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A4451F01566;
	Tue, 15 Dec 2026 12:38:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797338306;
	bh=v/xmF+4dYhfLdfWEV21GLCMnOm8XWRB0hDwHl6+Q2H8=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=epyV5gciaLOuvlx7kBYP+QVFv9Vri0OHJ5L663Erfw+6b5XgorOwojbmNeB2f7XvZ
	 7E8rQv0MoDy5K948B05e0jjPhhwh7cbG+JMkHq92ENR62ikDX5VeO0dmv4KI/TjJac
	 oWfhI+rfzMQCCgoCtpZ8FGwOGbMdhEwlfYJzGbftXv9E3XUBTJYEfeyAwUwjvc7xMk
	 tFfJTc2aoMChJyE/CVYdkIJsB0og/4KGNY/h7rruKoJGbQdWGMgGRipcBX4bHSuQc5
	 2RwJrwH1MtJkZvVRvwsTIvQo3gRyzYx0eQA+MqJZTvu3S6bqAZszJYV43Ru+rmH6YV
	 ZUGSKSXpiYgxQ==
From: Vinod Koul <vkoul@kernel.org>
To: Frank Li <Frank.Li@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, 
 Koichiro Den <den@valinux.co.jp>
Cc: Gustavo Pimentel <Gustavo.Pimentel@synopsys.com>, 
 Serge Semin <fancer.lancer@gmail.com>, Cai Huoqing <cai.huoqing@linux.dev>, 
 Niklas Cassel <cassel@kernel.org>, Devendra K Verma <devverma@amd.com>, 
 dmaengine@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-pci@vger.kernel.org
In-Reply-To: <20261107133027.364237-1-den@valinux.co.jp>
References: <20261107133027.364237-1-den@valinux.co.jp>
Subject: Re: [PATCH v8 0/7] dmaengine: dw-edma: Support dynamic LL appends
Message-Id: <179733830218.276377.16511547684411820886.b4-ty@kernel.org>
Date: Tue, 15 Dec 2026 18:08:22 +0530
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


On Sat, 07 Nov 2026 22:30:20 +0900, Koichiro Den wrote:
> This series lets dw-edma append requests to a running circular linked
> list (LL) using PCS-CCS-CB-TCB Producer-Consumer Synchronization. This
> reduces stop/start cycles between descriptors.
> 
> v8 fixes the premature LL completion reported by Sashiko on v7 patch 6
> and picks up Frank's Reviewed-by tags (dropped on patches 2 and 4 due to
> updates). I reran the tests, with additional tuning on K3 and S4 to
> reduce run-to-run variation. See below.
> 
> [...]

Applied, thanks!

[1/7] dmaengine: dw-edma: Add a channel transfer size operation
      commit: 4deded2e883325b2f9d8f53fabd561a2c2c25307
[2/7] dmaengine: dw-edma: Avoid resetting an LL on stale stopped status
      commit: 7c3e504b165360b325a9a5bd841f35ad38959c4c
[3/7] dmaengine: dw-edma: Factor out descriptor completion
      commit: b41adb7c854ef37b4fc5be3990798b08f251eaf0
[4/7] dmaengine: dw-edma: Reclaim LL entries from hardware progress
      commit: 4a0c922f02821ab0917376efe14908f03898473c
[5/7] dmaengine: dw-edma: Use HDMA watermark interrupts as LL progress
      commit: edca19fb5c0de8c8557aa18eb1288d6b34119faa
[6/7] dmaengine: dw-edma: Dynamically append requests while running
      commit: cc2f62ca350a0cba63326f8101e2d9c50404bbcd
[7/7] dmaengine: dw-edma: Add trace support
      commit: 1171554c40accacc979ee736f7e08656d9249950

Best regards,
-- 
~Vinod


