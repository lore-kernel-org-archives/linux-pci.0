Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836922;
	b=qid89noNxWUCslgogVvhJI/XV0BdV5R53AgGAsTC+DM9btdwRIHBubPLgctk7Uo72EaJ
	 d9UfeGgkk6vsKdrNC/wZeleb9ivrqh4NZLBEIuqoyVztRokm809unNg3RGFBhhfPoXlz/
	 RJE7A2kLfQBorAovmrpHK3xLSZ8rNPoFdYm883Raalu2hTMgZ6OYBrzeC4o4sqo1Jjt5x
	 08eMTwWc0/BvQ44KmzHVn/PM4xBvwS38jmTPmC6tz2Q1KWwUEj6+09Krs8FPsvaSjc10X
	 S7IJjWRN1g6DRSX3VbnC0McBaxdsTXf8B2s3kYbfm0NPEX1T8T+kVBiFRw982Wh95sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836922;
	h=Received:MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:
	 From:To:Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=K5u9GA2nI5/Tv5zhcxZhKFbxn+Kg2F8p3pOAzsdCLig=;
	b=32s82iFRk2pyq9XLBNq3o/a0+44l89DZFw3wYzhrI+ZIZrKbRvIW1xtSCH9YSg/Ol61l
	 bHDKNybbSS7yoqTFX6f9z6Tqml0FVMwn3JvytxB1vsWTvzwIa6tbFj1zhg8x2lwiqMMqs
	 nG3ZdroKewA5f8gS6fdo+sdsyDTnS+8air9ShSZZJXJovEQWfjopGAy7puPjRVjpW9Egk
	 3+9qChZvDmvgs+hQaEA3cCrlIIQ+JOsTDrNlG5tCA/GtGxV9QMv7DYSGGRu+eib0yxisH
	 qkq+7Ov3Am4c7GVdIe4g59nploGfXHuyNaXET00OcOEAaQ64o28k9A3F9FqjyMDSyLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54E20606A31D;
	Wed,  9 Dec 2026 17:22:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 039FB1F00A12;
	Wed,  9 Dec 2026 17:21:57 +0000 (UTC)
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
Subject: Re: [PATCH] PCI: rcar-gen4: Use maximum link width from driver
 data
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
In-Reply-To: <20261129154412.278616-1-marek.vasut+renesas@mailbox.org>
References: <20261129154412.278616-1-marek.vasut+renesas@mailbox.org>
Date: Wed, 09 Dec 2026 22:51:54 +0530
Message-Id: <179683691437.82809.11802319027253565008.b4-reply@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1375;
 i=manivannan.sadhasivam@oss.qualcomm.com; h=from:subject:message-id;
 bh=KZrSZtZPCvpjlboUAw3bV8tqpecoF0TCl26CLbUKFoo=;
 b=owEBbQGS/pANAwAKAVWfEeb+kc71AcsmYgBrGY41nGBbZPhBPc4TtQ4jpdfgp7nhq4+WQpfnZ
 7v3JKcA1uuJATMEAAEKAB0WIQRnpUMqgUjL2KRYJ5dVnxHm/pHO9QUCaxmONQAKCRBVnxHm/pHO
 9aBUCACjVS99QaO+7EDuXiInZdPPLgJNBbA6gHUQUFxfMaXY+DZQIQ7RYy0SGjVIcduw5RiBOzv
 o8zdGq2fkYzEwnHNN1ioNQ77aEWTDvV0oOleO7J8csOp+JSvbk5wbSIIeEd/8k+Yxhch/fe4S7z
 /jQBLM3wGmxPO39fKZ1iQFxNw1zAZNM3bC6ltZon6FnYoWqNJf/Q1KTxMin+sAbd+IL7UbBhFVt
 GNjDnaffVwk+JBFll37mqBB+XfMUhitbMBHuWleM/8spH2HGR303er4qkUJs1zhKia1re77+reE
 H+1XB4l3mOekx2YJBNwswlJYDxYoal9Vjvz8nVl+MRqPpS2R
X-Developer-Key: i=manivannan.sadhasivam@oss.qualcomm.com; a=openpgp;
 fpr=C668AEC3C3188E4C611465E7488550E901166008

On 2026-11-29 16:43 +0100, Marek Vasut wrote:
> Stop hard-coding comparison with a magic number, instead use maximum
> link width from newly introduced .max_link_width driver data field.
> Note that it is not possible to invoke dw_pcie_link_get_max_link_width()
> to read out the maximum link width out of the controller registers,
> because the controller is not yet initialized enough for that to pass
> in rcar_gen4_pcie_common_init(), therefore the driver data approach.
> No functional change.
> 
> Signed-off-by: Marek Vasut <marek.vasut+renesas@mailbox.org>
> ---
> Cc: "Krzysztof Wilczyński" <kwilczynski@kernel.org>
> Cc: Bjorn Helgaas <bhelgaas@google.com>
> Cc: Geert Uytterhoeven <geert+renesas@glider.be>
> Cc: Koichiro Den <den@valinux.co.jp>
> Cc: Lorenzo Pieralisi <lpieralisi@kernel.org>
> Cc: Magnus Damm <magnus.damm@gmail.com>
> Cc: Manivannan Sadhasivam <mani@kernel.org>
> Cc: Rob Herring <robh@kernel.org>
> Cc: Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>
> Cc: linux-pci@vger.kernel.org
> Cc: linux-renesas-soc@vger.kernel.org
> ---
> DEPENDS: https://lore.kernel.org/linux-pci/20261129154135.277882-1-marek.vasut+renesas@mailbox.org/
>          patch ordering dependency, not functional dependency

Since the dependent patch is not going to get merged, can you send this patch
without that dependency?

- Mani


