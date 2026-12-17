Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797520216;
	b=2ZB6SqQXa0buPhUYmcvfKVwU0ogotBmd/zzWuxOGuiV1aYCcuFfWPXNEku6ZK0ZgDDyF
	 CevRdgzItfpoagGJY6d593Puedg77eXTYNdRN+1pXw/erUCAkznu/9cjBrO6BxxYFsoW8
	 BoahZT81jx7vFQDP59+3ceJVm+DKEf+TRlNOwt0Olc7PvAPyq9uVL/IFlYwgXFBk1WaTx
	 w6M3ukhXZVpNCbUXBcGRMlPvlcZ4y8E4qp8+Mv2/WY/Jh/8BbZPGB5dgcuJbMImS+UgUM
	 E+eiYcDMYLpsNHmeZglR0Fl1/JMA3v03jLpFFkIkR6M/OEhXeFNrN0lWoDjNh84J48w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797520216;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=2Wl1TBBhl7qB0JxZD6bPakwqvjQuPgC6KoRWRIdr2bY=;
	b=OH7ehej1YBP82NoHoexMIeGdIqmUK6zBcqTb4Toez5aS42xlGOu0SQf6/s2NM7CviGqf
	 TRn5UdEhnjU6XdjoaQhv5XIKEQ9ObcRT1jqfhDewIois7n0b+ZdGt8QNpb93LZy/yYUPR
	 WjliGJrdGkkhAL3LIrPPX+u8nM7drD9fw+0tcMi+A0gilF41Sz2TInF0rJjTNyWyuK9bQ
	 lnEyXkCqOieO+21OTKNcgRLPcp4mvtxL3O76Ajo5LKuryv4UXOJyKpXVj03EfYO3ACCsv
	 pY0qn6HomcA0rZQ+PkVn80bRhnAJzqLbeOhTDvImPpTC4Jz833s9rSVE45AU8Eiedcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TCqInghu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43141606A31D;
	Thu, 17 Dec 2026 15:10:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TCqInghu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3679A1F000E8;
	Thu, 17 Dec 2026 15:10:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797520215;
	bh=2Wl1TBBhl7qB0JxZD6bPakwqvjQuPgC6KoRWRIdr2bY=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=TCqInghuzdFRYYRYdSJ0798dIimQ2+7QDoIf23nnISMsatVZGaE9h48z5S9GVt/rU
	 L+l7/a9PkZ6+UCcZKnRKGU6ylcQWhMhiz85xkDtjS4z5wEk7vsZG8hOx/PBi8PivFd
	 YDuH426IlWQu31AgXZW6Qk5NZluf2iNAO7Id4tAWSLxw4TbqsKAm9KwlFwLdHZ0VGZ
	 Fefp5gcP62DNTnIG4owuISp+nQdeSQ+UlNRehWyK6hswvyu957uh/KX/AQVGrBMQB3
	 nss+w9rfdL5nvATfGg6PLue1M9xJtXjoW4U3vBYAMDfajPreER/kwjGNhrwVVzrFs0
	 0+shQT5b8L1bw==
From: Manivannan Sadhasivam <mani@kernel.org>
To: Jacky Chou <jacky_chou@aspeedtech.com>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, Mo Elbadry <elbadrym@google.com>
Cc: Rob Herring <robh@kernel.org>, Joel Stanley <joel@jms.id.au>, 
 Andrew Jeffery <andrew@codeconstruct.com.au>, 
 Ryan Chen <ryan_chen@aspeedtech.com>, 
 Billy Tsai <billy_tsai@aspeedtech.com>, linux-pci@vger.kernel.org, 
 linux-aspeed@lists.ozlabs.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <1797369397.series_3_pci_aspeed.00.elbadrym@google.com>
References: <1797369397.series_3_pci_aspeed.00.elbadrym@google.com>
Subject: Re: [PATCH] PCI: aspeed: Use fsleep() instead of mdelay() in
 aspeed_host_reset()
Message-Id: <179752021079.121130.9480164579357896223.b4-ty@b4>
Date: Thu, 17 Dec 2026 20:40:10 +0530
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


On Tue, 15 Dec 2026 21:16:37 +0000, Mo Elbadry wrote:
> aspeed_host_reset() is called exclusively from sleepable platform setup
> paths (aspeed_ast2600_setup() and aspeed_ast2700_setup()) during
> asynchronous driver probe, alongside msleep(PCIE_RESET_CONFIG_WAIT_MS).
> 
> Holding a CPU in a 10 ms busy-wait loop via mdelay(ASPEED_RESET_RC_WAIT_MS)
> wastes boot CPU cycles that could run concurrent asynchronous probes on
> 2-4 core Aspeed BMCs. Replace mdelay() with fsleep() so the thread yields
> cleanly during the reset assertion window.
> 
> [...]

Applied, thanks!

[1/1] PCI: aspeed: Use fsleep() instead of mdelay() in aspeed_host_reset()
      commit: 8a7feb3ed69138f56962513ae57a1438819558c6

Best regards,
-- 
மணிவண்ணன் சதாசிவம்


