Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837002;
	b=5PG6vakUR69WLRpZSsCl6yPp6haKzkfPVFPFV4DziM1i4nphSSqYl4zudpJiuIDaSPQR
	 BIG51HW3XS74LrQoQll3+iAJryzt+QnR5j8ND1puxxVK1NP2ZnnHDdFciLkWJBWQ3cOWp
	 L3MCujMVhVadIsLSI40kZVSlO/l6XON0VsHHBrk4Kt2MhOMzo5IUehTHf0hzVN808teGm
	 mlm+jl7hnXrT4VNRq7DDhvpp1OU/SPjnbD7S93th5s5X6LbbajmCp+79jBl+sntmyq1S3
	 Gz+Ie9DmuEreYJ+4Tj8nQkj3nNIGiMvL0NjcYKrWOvZ7rSOUDawlnMeptJ366tzP8dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837002;
	h=Received:MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:
	 From:To:Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=QpbSgOOovNMI7T0LkEN+hVe/Z9FpqZM7OQIg3cbtpRs=;
	b=1lEmm+OzDrXkdI5WydBEOqU207BAp4IIO7Ud7/bDDabW9VprUKJR6a0kwNklwVMzchkS
	 GxW5Yr9eQX6PO3beOHmlNFu+EoZaM+C4EbUPLRChC/kVTaLoWmZNnbRIn5AtGGjazrbFq
	 mqJyrwF6eaqUTK9+i6PJEqWfmvTXmmq4FybHxOMMPmedo0b84bYNwACmpJ1S6quE7Yjr4
	 8ye8lnQ2PBGjZozeBxHAUfctayd05+xCUgCoQ2rAtE9V3Sskju1Nq6eKRyGUEohxyaKMD
	 K2xyzqnwSuhB0wC5EMb0rhy5BQ3EMZ7/KeqTLGiDiFnEK2y0vAQ4tdpiSunJmMMBfQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0EBA606A32D;
	Wed,  9 Dec 2026 17:23:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A4FFB1F0092B;
	Wed,  9 Dec 2026 17:23:17 +0000 (UTC)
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
Subject: Re: [PATCH] PCI: rcar-gen4: Clear common clock bit on R-Car Gen5
 SoC controller
From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
To: Marek Vasut <marek.vasut+renesas@mailbox.org>
Cc: linux-pci@vger.kernel.org, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, 
 Geert Uytterhoeven <geert+renesas@glider.be>, 
 Koichiro Den <den@valinux.co.jp>, Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 Magnus Damm <magnus.damm@gmail.com>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>, 
 linux-renesas-soc@vger.kernel.org
In-Reply-To: <20261129154046.277849-1-marek.vasut+renesas@mailbox.org>
References: <20261129154046.277849-1-marek.vasut+renesas@mailbox.org>
Date: Wed, 09 Dec 2026 22:53:13 +0530
Message-Id: <179683699395.82809.7530941161975621627.b4-reply@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=278;
 i=manivannan.sadhasivam@oss.qualcomm.com; h=from:subject:message-id;
 bh=zipyHBMh97A+dpPDJYLI5IGJcycePUTTVD6FAkN42CA=;
 b=owEBbQGS/pANAwAKAVWfEeb+kc71AcsmYgBrGY6E7oT39TKqp63bbNrwcP/GZXUyfF6enGbdM
 CblcdjyESqJATMEAAEKAB0WIQRnpUMqgUjL2KRYJ5dVnxHm/pHO9QUCaxmOhAAKCRBVnxHm/pHO
 9d2OCACX4aSMFFWdHSbblQteKGeycAauu7RoBgIgzeC89D17E0cfYwshwzZUBaWZDArXJizUmLL
 nMrwgqKI5yQF16/EjZKMnVVu1GFKMRcBhol0wV58LHIppTO7QqcLFMr+aSO6A/6ArSCOBzUNg7F
 j9kp+IYcGAldhuhBXtH8ll7SIRlQBIEGGoV3r4CiTRLF2PAmUipLsIzWgV6yQrxDt9qHyrHCk0h
 RyHuriCO5HzYn3hV7Nn8AV8SamNCkA6vtwHOVp5OeCW00brzLz8D5uasg8bqgtJkBvMruOc0TYD
 EtlNBvyV7h90wwaxmT961gMKgTKl+AK9oKVv/9vIPqtzJUhT
X-Developer-Key: i=manivannan.sadhasivam@oss.qualcomm.com; a=openpgp;
 fpr=C668AEC3C3188E4C611465E7488550E901166008

On 2026-11-29 16:40 +0100, Marek Vasut wrote:
> The R-Car Gen5 SoC uses the controller in SRIS mode, without common
> clock. Clear the common clock bit from link control register.
> 

This patch also needs the new DT property that Niklas has proposed, isn't it?

- Mani


