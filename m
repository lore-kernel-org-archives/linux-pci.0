Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919512;
	b=HECHWJtkVfZ/ACIAzGeHdTNvCnNKXvpn9szlDgl3mF+Y9alLUBw16PAXwJkaM4lQxKTz
	 nO/kW8KaoI+YN/Kd4L/uNJBNKPXWeFvpLU9B0gRPgkzK9I/utdYuK9XaaR735Ta39Obey
	 kTvWMLEwKU/nNfD98xLlaZrtAZ96bTYvUVAtqeITLSgrXTT5+5w8qQIQsYJ8oWG30vns3
	 /F7PgqSiv/SDSZCvdV2BjEOPp0WCAHnHaViyoDwl59l3iFSyQbQ14vYCa57badIR18+n+
	 m28Vcqhj3lE8ph8CrBGCMfFu4gYUm4ARJlVTvlCQO4Mtu5JScDlK+tzP6MFEMxVU0TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919512;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=/7Dnbs7nyCiypi0eyQyORD/B22Mx30XVQ36CXLbRm9A=;
	b=17wP0/F/fa5Rz9ircMnrXiz6WYdASzrcUbbzAEEfISnzYRDY3N/53ty1ugjtTSCzT0iG
	 60QANU4DyvHxNETEiFbSUtYiXH4q/2AQGsMgyV2yVuAF0VG7yKCSypMSN7MFTiREFi274
	 MjHNEbE/CMtsN7HF5j3tqFq8WTft9aQFZFRlLNNs7ZF+qstg5Fw4j6q9/ZbIZ1CIG0ItZ
	 heMFYhAHwBxFznRzO9kglsLt9Ly4TJSCL7lD24w6dmOiPgRxH+ZnjY7Rub/fDziRnTgVp
	 R3gJtlMTf/qGMLJY0lbpRlOBDzjQj1mAKyq1D9D73xEwvf76WcRiGKiuXwExwX9iFxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tuw4EJbr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DF81606A31A
	for <linux-pci@vger.kernel.org>; Thu, 10 Dec 2026 16:18:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tuw4EJbr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD9E71F00A04;
	Thu, 10 Dec 2026 16:18:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796919512;
	bh=/7Dnbs7nyCiypi0eyQyORD/B22Mx30XVQ36CXLbRm9A=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=Tuw4EJbrl0hEzveAfy5krKQmocodHXN/5iXoTJnkYatAK9OA6/zoWm91dvxvS8WPa
	 /o1cg9Q7MtjjKSdLyrYbZM5prr8oUBAIS3TVdeNMavadSHQrWLAqjRT/f6Fn/VfiT1
	 ebSsRSsBH1x17MNMUwKQilZU4V7VrCj+u3i5hsn2a6ajn+akeFQk0Xz4BNiuZ6dOj0
	 qQUXxao//nLjJq25iAA6g4u2I2Z+Ww4utrWynJV731ItnRoiu1p2wATVI7/WAFJQnd
	 cJSmc2xod+eX0ACKcN39TdiBLSLqHWTPgYUWEznkTEx6N1LxYOPOT/0svPQGxOBnNZ
	 suhwBWgRMuAOA==
From: Manivannan Sadhasivam <mani@kernel.org>
To: lpieralisi@kernel.org, kwilczynski@kernel.org, robh@kernel.org, 
 bhelgaas@google.com, mcoquelin.stm32@gmail.com, 
 alexandre.torgue@foss.st.com, Christian Bruel <christian.bruel@foss.st.com>
Cc: linux-pci@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, 
 linux-arm-kernel@lists.infradead.org, fabrice.gasnier@foss.st.com
In-Reply-To: <20261208165239.962501-1-christian.bruel@foss.st.com>
References: <20261208165239.962501-1-christian.bruel@foss.st.com>
Subject: Re: [PATCH] PCI: stm32: Skip polling L2 acks
Message-Id: <179691950823.831185.5952318143387312296.b4-ty@b4>
Date: Thu, 10 Dec 2026 21:48:28 +0530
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


On Tue, 08 Dec 2026 17:52:39 +0100, Christian Bruel wrote:
> STM32 PCIe does not support L2/L3 Ready, so the poll is not
> meaningful here. Thus set skip_l23_ready to skip polling the L2/L3 Acks.
> 
> Similar issue was addressed on imx6 platform:
> https://patch.msgid.link/20260114083300.3689672-2-hongxing.zhu@nxp.com
> 
> 
> [...]

Applied, thanks!

[1/1] PCI: stm32: Skip polling L2 acks
      commit: 2ddd65d9def51ed743266ee94bcb2892e77bcc9e

Best regards,
-- 
மணிவண்ணன் சதாசிவம்


