Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906870;
	b=JE+Cai9btUDYM7voVWTKV9Z0Qf1Z1IY3OpBuHLk760y31IeFxHDYz4lmDYua1hbfxfNV
	 auA9nZUjhUuNWhxJmzrj3miEeu2uEPa98btQFHtOuTZJAzTPIcArcVZhjeBkvAOTXucCV
	 adNxD4IzPiMFH4b5ryA5pCiVaCFTwMdRUXMN1B9netwv+fMy7vWoV7D0rn/GqypTK5gfX
	 o6o9cap8PBpI3SQC9t0MUIoStFEmZ+CRsymC0v9T7gOaQCZKIv7oKqEAqVnAlpdFrekMO
	 PZ6rIE2HHc6evgzVhvOvtzvx/waT/ZkdjmHYjq2uUciGneT5wgir/aWHMLd/PAEv2hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906870;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:X-HM-Spam-Status:
	 DKIM-Signature;
	bh=P4yVhrgaTXkp9zDnKTK6yH87Pjz9bu5Rp1b11yOy//k=;
	b=111/xsgScm0MrO2Bjb1OFOaEdi3mJmw/STF2VmW8SFNHP5O7xhLoAIB2DhyqmwXYrK/p
	 bB2usz9SDjJctR3MtNRhtQ6drkm6Kt9uapkUcNSVdVZHZJRjH34NgyMagwTffHUBK012j
	 ang0SdhDMpA7QfbUfvSN6yHHdP1rI5M+fWpdukILFzUmKYVVbV5WQIj8TV3iMt0FHMgOM
	 lIjDi9uzRczNId25iXhHKwc8tWFL+txjaeBRsk7QpeMf8EMS3LUB2moooqx0oxBxr8Gcn
	 V3FX/e0IApA27W7kq1sG8WDcE1R3CssFyUHDfdHLchB2ovyrm1hwCTGN2Tn0tPio7Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b="b/1jcIPF";
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD9DF606A327
	for <linux-pci@vger.kernel.org>; Thu, 10 Dec 2026 12:47:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD9DF606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=b/1jcIPF
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7076afd29;
	Thu, 10 Dec 2026 20:47:43 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: manivannan.sadhasivam@oss.qualcomm.com
Cc: hayashi.kunihiko@socionext.com,
	lpieralisi@kernel.org,
	kwilczynski@kernel.org,
	bhelgaas@google.com,
	mhiramat@kernel.org,
	p.zabel@pengutronix.de,
	robh@kernel.org,
	linux-pci@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] PCI: uniphier: Tear down legacy interrupts on host removal
Date: Thu, 10 Dec 2026 20:47:42 +0800
Message-ID: <20261210124742.156998-1-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179683536385.82809.1150165211496527075.b4-reply@b4>
References: <20261130-7242f82796-u44-0@mail.sdu.edu.cn> <179683536385.82809.1150165211496527075.b4-reply@b4>
Content-Type: text/plain; charset="us-ascii"
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa25ffeca4203a1kunm5f75dc95935cf
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZQh1JVkJLTUJIS05PS0saT1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lITk
	NDVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=b/1jcIPFBk4CbsVkcHI4HFCo9KcvKc1Ra/GG2rYxImRSeAN8iqw6hugzGp7UtudEGtyHsdKM59lXSmy/+rYIxS1X/pF+gEBslqoH/MZA5kf4byef/ivLuzKdy+d/0WNw+aSRNiiG+BP88yz7mKltEvtkLQXwBh15/10DkHjRZAk=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=P4yVhrgaTXkp9zDnKTK6yH87Pjz9bu5Rp1b11yOy//k=;
	h=date:mime-version:subject:message-id:from;

Hi Mani,

Thanks for pointing me to the note. I missed the restriction on
runtime removal for hosts that provide their own INTx domain.

Would you prefer a v2 limited to unwinding a failed host probe,
without adding a runtime remove callback? If so, I'll send that.

Kunihiko, thanks for testing this on the board.

Thanks,
Guangshuo
