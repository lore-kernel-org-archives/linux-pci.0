Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829660;
	b=Nz6DRuMFUt+wMGejAbpYXdrYsc9BZKSJE9hosXpigWEm0weK656oQrbIfIEf85KC89lP
	 w3n6e78ND0Gs8RYFj7CiFyA1vIVf+Efp5OwnxSekCLQOWYBcllohs3PeIzXZ1nWrwuJfB
	 2VZgffCWIYGdh3bjx/jdnv63DtMN6SG85gN+ZMe6F7YNXxN5K9iK7cSmC7uC/f49x+wxZ
	 pNMl8p5g3zwy0oaF01fOfuj400q2KMpSesbPJqy8/gYuQMi3STze7iJB09zfZNb3OVgMQ
	 g/UJd7WLTJ708i4klgC3Xaq18Wf7gxCLKo4kWDScMTu4F5lYOKJFSnekRpT839fzblA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829660;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=kvDAXYepi/5gpAvno5U7vR7mNjHBH+17dO2CSL0yaBg=;
	b=3e17U6xB3GjfykJ4McMfRdLSZzoajzvp8GIDAgqPjkEQHzU4dQcHIzJ1XC3GwNUK8Gee
	 VRUXkXevkgdlWcEkEe+AqTf0ks/uXgYQjp7pW+qMjeb2wnV3jaLxMUIxcB/4MOpB7Bj9J
	 mQeKvcDJwTb6G+AcsUuv6jbpIJ6xUyfBj8gVBpjq+VdWPW9Yx0/S2Nki7tK1+g9YXLjGG
	 2Wc6v6hiwbXYwvlazjy/eXHk86DVFw9FeCEqZFCIGYk8Pq5efMXHpDX2w29a8WvjNuk7g
	 3xVnOkNe6xfZuU5x3/W95kzz3M17AtOBYnjhNiu3i93lJWfbEs70x1aqkDA6WrrkPSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J9j4Xe7V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78CB7606A31D;
	Wed,  9 Dec 2026 15:21:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J9j4Xe7V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 82C5A1F0092B;
	Wed,  9 Dec 2026 15:20:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796829660;
	bh=kvDAXYepi/5gpAvno5U7vR7mNjHBH+17dO2CSL0yaBg=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=J9j4Xe7VRO8TphnQ5H9qEKDYriEr8gDqqAmmuxQQsUYkNGaB8JGHGwwLt9von+2Ks
	 +g3dBcqgfHZ1XkS1kqQx1vFYCwaOzprmtCsXBBFtuJpFOwUM0qz9IpAr7/omT3phhe
	 09bj/LADt1lpO8OpGO5aRjHdZ07wvO0TV0RdHZxhC96HATeDELcvNPI9hrAVulFeen
	 8dpu2JRwD0J9NzTl0l78JiJPZiFuChJ5CkX/ideZT9NHlgbwyGzinDlj8d0J2SHzX9
	 QxLx5/OcWmrEipxYKxktjLrFLUe1s7chfJnyu9H263mrY4LDxJwBkUPyhyeqgxvuFZ
	 bc9Eb4u8bNKdg==
From: Manivannan Sadhasivam <mani@kernel.org>
To: Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, 
 =?utf-8?q?Fr=C3=A9d=C3=A9ric_Mah=C3=A9?= <frederic.mahe@cirad.fr>
Cc: Rob Herring <robh@kernel.org>, Yixun Lan <dlan@kernel.org>, 
 Troy Mitchell <troy.mitchell@linux.spacemit.com>, 
 Alex Elder <elder@riscstar.com>, 
 Encrow Thorne <encrow.thorne@linux.spacemit.com>, 
 Aurelien Jarno <aurelien@aurel32.net>, linux-pci@vger.kernel.org, 
 spacemit@lists.linux.dev, linux-riscv@lists.infradead.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261117085508.83388-1-frederic.mahe@cirad.fr>
References: <20261117085508.83388-1-frederic.mahe@cirad.fr>
Subject: Re: [PATCH] PCI: spacemit-k1: Request the Gen2 speed change once
 the link is up
Message-Id: <179682965511.650919.2769677782493330972.b4-ty@b4>
Date: Wed, 09 Dec 2026 20:50:55 +0530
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


On Tue, 17 Nov 2026 09:55:06 +0100, Frédéric Mahé wrote:
> On a Banana Pi BPI-F3, an NVMe SSD in the M.2 slot (pcie1) always comes
> up at 2.5 GT/s, although the root port and the drive both support
> 5 GT/s. The Directed Speed Change that dw_pcie_setup_rc() requests
> before the LTSSM is enabled has no effect on K1. Setting Retrain Link
> in the root port's Link Control from userspace brings the link to
> 5 GT/s, so the link itself is fine.
> 
> [...]

Applied, thanks!

[1/1] PCI: spacemit-k1: Request the Gen2 speed change once the link is up
      (no commit info)

Best regards,
-- 
மணிவண்ணன் சதாசிவம்


