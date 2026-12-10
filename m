Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919503;
	b=nb8N8/7D6zFK6YzS4ydg8reWqm5Vu/KxGaxYGHUyIyEew2LpCGTbcOTsOR9pjZPotRen
	 mXTsQYRuUDGmV7zeV07tTharv5OPgD358daiEZsiBlZ4p2F2+hc3+ouKioxGYPwWY9maq
	 kFPSNZUyLeMU9hJoQCLIIq7erCISVWlpCGbR8cKC8PcsdP8fq9FKcR+rLFWzF+o02Cpqv
	 hN04Ux2AnoZiE7elumkHRrleZ7ppwaszyjKX/fRmmBlj2k7/ePW/sAKpNGVzKrQHWNSoz
	 0DFXdPF0o8EQ0KIvS9+EnfOpLbZ/DwqBFRMmuQewPOYI+vceNO3xdMB5rlXY16fr0uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919503;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=JsVAfI76vpHALUGUSBAyjPy+HoWEqUT5vovQVUNN6xA=;
	b=21wkc4Q1BuBk1eDWWG1KsUwp/mbErS+Kk5erC34/I1kKzw7kSbj+JVzOhkzQ2kLufJUT
	 F+MX2YckNK6ejgBP26Fu/ph0vxiIcqu29g4A8FqjWHzrUHGJvLSQK7mnqfcTrfFhHFRke
	 F9JwOnXwR4FzB7LRGILgaCRsbtq1SCJddxFEn0CMNwrxzt7iPTy98wgfrJe7SPSvtfjmu
	 S2I5Y6szGHIiRB6imvC4vYXuNBILZixBmL0pHPDsgiKOKuhqWlq8pPKKYx+9hMaHKMsoL
	 OGtZG5mxsHje9TBldNTlXRw1RspLRtrSqu9yxF/MHYMER3/6xNYcBQV27R1PfR5F/5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JsEmfBmH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EB3D606A325
	for <linux-pci@vger.kernel.org>; Thu, 10 Dec 2026 16:18:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JsEmfBmH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 974141F00A18;
	Thu, 10 Dec 2026 16:18:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796919503;
	bh=JsVAfI76vpHALUGUSBAyjPy+HoWEqUT5vovQVUNN6xA=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=JsEmfBmHXHkkvaktuKUGAgm40AsdsmeZO8N9eL0ZrawcTM+QksDC8gPWzUpXyfqY1
	 Zaf/iKiUNNqEBTPxT3i2MxAkbkmt4DrpqFDhumfX7cfIpFFdLV3OcF37oIFGOA+9Fl
	 YQBGTo+MCrajQ7mwFFSf7iupzOd7BOKNhIRobPDEYCunDC76yTSMsj6UQyHsUdphf4
	 xELMKSyF1Iva+BWxBNTu6GVB3QvhirVqpxGnPdIQOb0L7Z3McKB+N8ME82cpQdm2/i
	 WKVs1kuLGflQghszNrpyNQSFE54C3IP5zB42wDXqpMXNPXKyDHyzja9hZubcQlXbfZ
	 dy2E+ZZpmKQag==
From: Manivannan Sadhasivam <mani@kernel.org>
To: srikanth.thokala@intel.com, Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Cc: lpieralisi@kernel.org, kwilczynski@kernel.org, robh@kernel.org, 
 bhelgaas@google.com, linux-pci@vger.kernel.org
In-Reply-To: <20261209132110.8016-1-liguangshuo@mail.sdu.edu.cn>
References: <20261209132110.8016-1-liguangshuo@mail.sdu.edu.cn>
Subject: Re: [PATCH] PCI: keembay: Fix potential stale MSI handler on probe
 failure
Message-Id: <179691950021.831146.12380773235943626512.b4-ty@b4>
Date: Thu, 10 Dec 2026 21:48:20 +0530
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


On Wed, 09 Dec 2026 21:21:10 +0800, Guangshuo Li wrote:
> If probe fails after installing the chained MSI handler, the parent
> IRQ retains a pointer to the freed controller data.
> 
> Keep the IRQ lookup early, but install the handler just before host
> initialization and clear it if that last step fails.
> 
> This issue was found by our static analysis tool under development.
> 
> [...]

Applied, thanks!

[1/1] PCI: keembay: Fix potential stale MSI handler on probe failure
      commit: 7c6ef10ba55de5a1161584f30626d298d178637c

Best regards,
-- 
மணிவண்ணன் சதாசிவம்


