Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826563;
	b=tkIMQqbV+j3wQYEPoggsBurYHwidlvGCAPqHkNGjQ66YmqKjZPvNv9ANp4MqI39G9K2M
	 did4IqLd0w4bTP6REI/I0WdRjAbYYeOZnAsvVVMQaVdtLGt3CJfmc7DO8t65dhltZC45Q
	 7Oge/6GP0M/vLpAV5fjulEbgK0pFwWN9JgBsJF+Bjto0IlGYIPALaTDh0CUtDKaSMMIzQ
	 PLDdJgPwoJ4XApIm+2ECKBleZKvWtTnMVv4gckiVP+xg5XO7iNTf4QL0SVGMdTZf2VVhR
	 R56b2aUMGgEUW7/1pzBm5WS3WZe1WLq1CK1RQrj+IUowsNVkkvQO8xRjJYlZjFt8c6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826563;
	h=Received:MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:
	 From:To:Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=cAZ8nARJNShdSh/A98dyq86HZ7ZOa2wL3Qc0ezfuM7w=;
	b=JQX3tcd3jOkXaFlERASqUkGOdh/zljuSkXz3VQkzz6qS54Fnmjpr0DSPS5v1ypn6n3wg
	 FPXfik4bI4EyScgWdQ/QeWV4usMJCPGOtDJV+mpDQTOryp2371e5RjHzxq1/Qen5/815y
	 oqPk/XY027nyCns538WUqX/K84b76v5S6IP0wuis9lM7eQmkdFdxYkcLs1EFgYAGYSpKY
	 iLwgmiNMbG2DubF18kz3mQxNxakNsa7ogUU4f6+PxyYwJgxpUrrIdzIlcmE0NsxKIayqU
	 387eR+8MX1mSfbArfOkwBHj8lv1+kWh3IHxFTXkUykgYw3B5mBBRAzkbnjNJShkmWpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47C00606A31D;
	Wed,  9 Dec 2026 14:29:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A2B61F0092B;
	Wed,  9 Dec 2026 14:29:17 +0000 (UTC)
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
Subject: Re: [PATCH RFC v3 0/6] PCI: rockchip-host: Handle unavailable
 downstream config space
From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
To: Matt Thompson <matt@boondocker.io>
Cc: Shawn Lin <shawn.lin@rock-chips.com>, 
 Bjorn Helgaas <bhelgaas@google.com>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Rob Herring <robh@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 linux-pci@vger.kernel.org, linux-rockchip@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Igor Velkov <iav@iav.lv>
In-Reply-To: <20261116-rfc-b4-v3-0-0bf052b68f2a@boondocker.io>
References: <20261116-rfc-b4-v3-0-0bf052b68f2a@boondocker.io>
Date: Wed, 09 Dec 2026 19:59:13 +0530
Message-Id: <179682655322.82809.11468893099375351277.b4-reply@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2604;
 i=manivannan.sadhasivam@oss.qualcomm.com; h=from:subject:message-id;
 bh=hPVZXBRv82PH+Xnu+ttRNBM9R7ZQOZ/2vWRZ+5WVwKg=;
 b=owEBbQGS/pANAwAKAVWfEeb+kc71AcsmYgBrGWW8yXeIx/A3V182B+49fRWrq9zD33tInd9jT
 vEkFWKSFL+JATMEAAEKAB0WIQRnpUMqgUjL2KRYJ5dVnxHm/pHO9QUCaxllvAAKCRBVnxHm/pHO
 9YPyCACFmRy6rArs2U9klubW64s5EEgOW0SbtzVlpnIuvrCVqqv5ZLCn8kxnAtlSKIrGkLxoqeq
 TFmR8fCUS9jhi18TnKtmy+L0p/9jaPLU65SUa3TwoPY76+Fj8pFlRyI+F3NpWiHvI/luRRFMVgM
 BUKZG4f0Op2K1ocgrFhKLa8IRDMo4jBYEg6A0B/souzNSXoIDyHFs1ToaF7xSPz7RZrGA0eTwvS
 uZgB0EQwiD12a7Jm22n7G3tAAoV2RlSWmnlkcNN8VZ7b+KI6mwOdpXNSxEsOdRQhgTSg0n9Heuk
 xtbjYs/r4p1+hs3eQwaGdmP4VXGMEWOFnavdgAuOf9HPuQ2P
X-Developer-Key: i=manivannan.sadhasivam@oss.qualcomm.com; a=openpgp;
 fpr=C668AEC3C3188E4C611465E7488550E901166008

On 2026-11-16 02:35 -0700, Matt Thompson wrote:
> On a RockPro64 v2.1 with a Kintex-7 FPGA endpoint, a downstream vendor
> ID read during a PCI rescan raised a synchronous external abort
> (ESR 0x96000210). The rescan task exited with IRQs disabled and the
> watchdog reported a lockup.
> 
> Patches 1 through 3 retain the downstream link check, the guarded
> arm64 read fixup, and the AXI link-down latch handling. The fixup
> handles current-EL synchronous external read aborts at the annotated
> instructions.
> 
> Testing repeated re-enable, retrain, and rescan exposed three further
> failures:
> 
> - PCI runtime resume replayed a saved Link Disable bit after userspace
>   cleared it. Patch 4 resumes the port before a sysfs write to Link
>   Control while holding the configuration access runtime PM reference.
> - The PHY could reach L0 while the data link stayed in initialization.
>   Patch 5 retains an early retrain request and issues it once if a
>   later downstream access finds initialization still pending.
> - The Rockchip PCIe client correctable-error interrupt fired at about
>   one million interrupts per second on CPU 0 and starved RCU. Patch 6
>   masks that controller-local notification. The standard AER service
>   remains on the root port's separate interrupt.
> 
> Validation used upstream commit 97d73c825122, these six patches, and
> Igor Velkov's separately posted probe and resume retry patch [1]. The
> combined source matches the audit branch [2]. The clean kernel
> completed 600 disable, re-enable, retrain, and rescan cycles with
> runtime PM set to auto. Each cycle found the FPGA without a driver
> rebind or a second userspace retrain request. The board stayed on the
> same boot, the client IRQ count remained zero, and the kernel logged
> no stall or SError. This test did not reproduce the asynchronous SError
> that Igor reported on Helios64 [3].
> 

This is design problem in many ARM SoCs with PCIe where the PCIe completion
timeouts end up causing AXI error and that's gets treated as either Synchronous
abort or SError. So there is no clean way to entirely avoid this issue in the
drivers. You can find many band-aids sprinkled throughout the controller
drivers, but all of them are racy, except R-Car Gen3 driver which handles it
gracefully due to the way config space access is done on that platform.

But the patches 1 and 6 do make sense on their own. So if you can send them
separately with relevant Fixes tag added to patch 6, I'll be happy to merge
them. Rest of the PCI patches are no-go.

- Mani


