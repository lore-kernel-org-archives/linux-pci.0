Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835900;
	b=YS1n1fHWK384CcuQj1ws3AQKuwmjzCFbQ5sMU34bQifSqe9yW+UNiJY8IqWaUdlWlBjz
	 hHVn7uTyNHQ5VN9ZsznGQYIOzBPCouk1HDzYmGn11+6Tx0B5fexcuyecaf1dc639+r+Qb
	 Hd6wjh60Vm7a0hbzzm8XcRUXioGVm1gdah5mmRvh5tkFWr8UQT2qGVeKG5YKUgLHo7sv1
	 lPNW7Ed7uAu16gvApL3aXWmiHJqL+zD+F1H9DzLTSQBx9+UzRF9qj/NvJYTRHJQ1SASJB
	 uYupyQFV6hn3mtLyUCjHlF13VXRQjyr0zmDTLwyjxcYsCsGOmwbKHn61g3KT+hi/9UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835900;
	h=Received:MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:
	 From:To:Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=Gu1Q1hgTWkqawj6H+1tEeSohz76S9n0FI0mHsYtCm2g=;
	b=hla+Dg/0auURnMtEq9QbiBFEZ14mwXxYS0j9J/KfsWBsK2h2e7Zxd8mfYjlJV7XD3eMP
	 bmA9c38lD5sgZDpN5rnuCofLH9etICa6IY2E3OHdyXCR72CDEmO0ZJKg5ynn8Bizs5FFg
	 m2dGzL6niCq8Jr7zxAIW+VrHlRUec3jwY+dmPnauovUcKFh7+6F2O9awYt+SYC2vC1MKo
	 cLS9JnpeHLFW7IQJelIGnGxmPUkyaIJ2ZmZq3iI0CLWdiIa/5U8jGFEp4OAhFux9fmxnB
	 XtMsJQg0EeJbBcdIAoDWqSJe8L73w5c0lBC+ojh7b0YIJI6SumZc3T10JwNfnUgaKJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C20B1606A32D
	for <linux-pci@vger.kernel.org>; Wed,  9 Dec 2026 17:05:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D4DAF1F00936;
	Wed,  9 Dec 2026 17:04:58 +0000 (UTC)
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
Subject: Re: [PATCH] PCI: apple: Fix device node leak in apple_msi_init()
From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
To: Yuwei Chen <2522445001@qq.com>
Cc: Marc Zyngier <maz@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, 
 linux-pci@vger.kernel.org
In-Reply-To: <tencent_516AA3AC2858D46B6E2B25A966A39463BB09@qq.com>
References: <tencent_516AA3AC2858D46B6E2B25A966A39463BB09@qq.com>
Date: Wed, 09 Dec 2026 22:34:55 +0530
Message-Id: <179683589510.82809.9191280909514036646.b4-reply@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=743;
 i=manivannan.sadhasivam@oss.qualcomm.com; h=from:subject:message-id;
 bh=+PQdNHTkvuLnQ53tBi2qoje1m7RFAZ8GkPSjINooo7s=;
 b=owEBbQGS/pANAwAKAVWfEeb+kc71AcsmYgBrGYo5b3Ey17VFEbg/GWMfwWhyfP0YoOMoOGROo
 wUJQwrLkDGJATMEAAEKAB0WIQRnpUMqgUjL2KRYJ5dVnxHm/pHO9QUCaxmKOQAKCRBVnxHm/pHO
 9U9CB/sGm1eLpRv7merZKsHjdi2bu844shk7aSFS4zmHCngCKTjAKCD2PHTPonWeOP8+Rx1go+I
 akbvqbZA7caOjCd9HtVQYtC6LfyR3U0vjB/ibRHb07rM+XS7QtUzKamVAkiq9D8CkrWmBjNVovd
 gNzO5/7hnKm0iDCWdLGTWJG28cnWzjwb9zT1g4zkNJRNQkFfGy3EWhA26M6xpDW+XTYluhwP1wr
 8O2PNWdKERsoPkXqJ0jFKD7WWm1xnpjOziydUKUcOFz5G5CEh37RIqd3ekzTJDS0Wc/6sOYSyio
 uKczklOnLtVs0G3786WryDfUlJgxt2uUs1PceUwY4hD5mX/T
X-Developer-Key: i=manivannan.sadhasivam@oss.qualcomm.com; a=openpgp;
 fpr=C668AEC3C3188E4C611465E7488550E901166008

On 2026-12-03 12:20 +0800, Yuwei Chen wrote:
> apple_msi_init() takes a reference on the parent interrupt controller
> node with of_parse_phandle_with_args().  of_phandle_args_to_fwspec()
> only copies the node pointer into pcie->fwspec, it does not take
> another reference, and nothing in the driver drops the one returned by
> the parse.  That reference is also still held on the error return that
> follows the "msi-ranges" parse.
> 
> Drop it once the fwspec has been filled, and on that earlier error
> return.
> 
> Fixes: 476c41ed4597 ("PCI: apple: Implement MSI support")
> Cc: stable@vger.kernel.org

Not needed.

> Signed-off-by: Yuwei Chen <2522445001@qq.com>

Please take a look at the Sashiko report.

- Mani


