Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836435;
	b=UDRHYIJxLF0m5PFVsAYWWVAXYxen/LwAPqPcrLTmWD3vYjSrLlagTSk+aT83c90pb5kZ
	 VQ0Jbzk1ObkMX/mJHI1vvoafyl51jWGLoUmbIZUtPD1f3gvzvPcXNcj53Kg/2bk2dmyLU
	 V5y49lA3hks0TtJ64UQAvVkJEYO/SOkgONBrxbk/5lsOTEZZPw7e3PmEU2rC6N8JXMbku
	 kQVdghaKWteQ+IB6z59MWgPfSNuGEWA32LB2M7pKflmn7url6JKT0BFji8NRDxxbxLjHA
	 sXYycpdMoTJ+l/3lW0vY+zq2i4UsRLISRIdqIwBP3W8fU7z9K22RppVhOx7uXR9Hfbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836435;
	h=Received:MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:
	 From:To:Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=SnYOx/1dDna+5EVCMtg8ina+se242zLk3JpU/XAwmzg=;
	b=iaqGcNo0PIYByfUHZPfO9GAqNbKtX4tKY5H+PNChQMIzkGLASAXizRZsgWLZeEWMAooe
	 /img99awOwq/WnQVBL0rYLS5Ea0TIhuIsxv6GGgmRfQaWxeGyjysBw+P8t+tsWyk2N8LA
	 C461E2hdsovUiUFCcR/VYuBiPnvWehJq6/zjz0EvYMgcOtr88npBrrntY7zDFRgyeu5fD
	 hpKYqyHBzVxF1W3HeappxghAUMYVGFNnm9I4r9s4SqPC5eOoA6PV0axp5++rNJQr/irLy
	 gjsZeJLlDeGAS2gNNoo71OlzdKD5CnmYZ+kJ2EvTTivswjh2xbvT18y7doyiByWBMBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23130606A31D;
	Wed,  9 Dec 2026 17:13:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AEF221F00936;
	Wed,  9 Dec 2026 17:13:53 +0000 (UTC)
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
Subject: Re: [PATCH v2] PCI: xilinx-nwl: Use devm_clk_get_enabled() in
 nwl_pcie_probe()
From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
To: sashiko-reviews@lists.linux.dev
Cc: Markus Elfring <Markus.Elfring@web.de>, linux-pci@vger.kernel.org
In-Reply-To: <sashiko-outbox-249989@kernel.org>
References: <4d62f3cc-f1da-46ea-aab7-1c69770399b3@web.de>
 <sashiko-outbox-249989@kernel.org>
Date: Wed, 09 Dec 2026 22:43:49 +0530
Message-Id: <179683642954.82809.15500767727734023391.b4-reply@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=436;
 i=manivannan.sadhasivam@oss.qualcomm.com; h=from:subject:message-id;
 bh=Tlh2NVXw/JJHDTfnrJ+Ov/x3AZjH2tp44aruulKOOQQ=;
 b=owEBbQGS/pANAwAKAVWfEeb+kc71AcsmYgBrGYxQdYMLpEdenjNRnu/+y0UwgN90tc31GRXHs
 TXLf27u1T6JATMEAAEKAB0WIQRnpUMqgUjL2KRYJ5dVnxHm/pHO9QUCaxmMUAAKCRBVnxHm/pHO
 9XtMB/9VrIDCK6XdJ6G1hVUbo7s0P9pYMvYAxtKgga+scSM69NK7SGq8s0jc+qE8EoIEpPemVK6
 ZwPxlL0amgRsZkuJOH6kJ1xlts6sa5LeOeBNVySxnkCG6IxQm5kaG98ei33d3CpNn1e5BBkeW7S
 pptuM37vfJIXRe9cW4IczTr4zazCuSkEsc+92dOvZSaOo+8FB3b/GZ1Cqb9A2Wav24W2pZyyP8b
 ih62QuQo2kSoIffDqhXpCcUmXYvUgVfPxMtrOczadQnReXwXGTmaNm5eg/0lZ7aRJxJK8/qXZfD
 w7POnZcZyFnCYbsORwT/YtlSpk2x2xieJECeFSZhAqhr4GgT
X-Developer-Key: i=manivannan.sadhasivam@oss.qualcomm.com; a=openpgp;
 fpr=C668AEC3C3188E4C611465E7488550E901166008

On 2026-12-04 14:37 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Low] PCI: xilinx-nwl: commit message lacks rationale and prose
>   formatting
> - [Low] PCI: xilinx-nwl: unused clk field retained in struct nwl_pcie
> - [Low] PCI: xilinx-nwl: dropped error log on clock failure in
>   nwl_pcie_probe()

All are valid comments.

- Mani


