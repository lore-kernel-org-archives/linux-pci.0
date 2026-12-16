Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797446085;
	b=wTNazxfmFbUAlENwiYgGGFTy+TAiErnrPDpjOSDcb9wECvjGUkurXG51TKHHzIRAkiFB
	 bCPsR4n4N8qI3Z+KNTvLTVULk6sYKxPRHlxFmpov8atKKZEGtZWlU0UHqgAbmP+3pYegy
	 QTxnsV2IKfXQK0mim/9bJ1lp3vhYPu2ZGd2qrFYaAiFiUw/FJSKshOd9wh7rju+3vO+nK
	 9mjjPQP3MCCfoKOvaJZpcQPJHb9FaZ6zwhbzRHmNrmfDep6xbCiIqSPgnCrpPAn1jfwpc
	 suC3hOtGjutOBZjgMERrsvbxrZCG7su3XxG3wTUnd+dUxHTeZWSZeESULahzB6uXS9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797446085;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=R5FJOkme6o3coIKH54Z6aqbRCvnos1LMAH46d8ZDddA=;
	b=VZ/JQpC9C764pDSEq4qsndKRK6L2IcnhHmW3Mbg0hhMAUDjyO7G1sI7W//nzX/7BJS9K
	 /vwwd1Bg50gYCjqEZSwGBS/q5WpGuSg7j/euQOI0Aq45MhuOND4tXcLDwLl3TuPOkxo3g
	 pRyoCg1elA8y5Zmvdt8CGrI+YM1x0Dn8tMtjiqxOi9lfw9eY1dHBxYzJoA/7a+s4aIFKn
	 qWIWlarhLEU/K9HjdCWpTULMxqEG7Inm6Bv63r0qpCIso0nVcLvY+zns5ltI9XvMSFPXA
	 0qRwpLMSWX7SfLvn8rHoM1726n1kUkp9TDspEIE3l9+sAF48itKxcdiAErT42mQ8LSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NaGoyIWS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B4EC606A320
	for <linux-pci@vger.kernel.org>; Wed, 16 Dec 2026 18:34:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NaGoyIWS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C62E1F00936;
	Wed, 16 Dec 2026 18:34:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797446085;
	bh=R5FJOkme6o3coIKH54Z6aqbRCvnos1LMAH46d8ZDddA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NaGoyIWS2mdDI1JfM6/+3Z8oJyiJ+kkEAaBI4D9godAqTV9uYq0GcXNzlA4b/OodS
	 8fTEH+u9G9YjIeD8mdNO8Er3hrRhmLgQm/a8gMgB7h6cm5I+tg+9EpV12ulTO3J+hU
	 r8WOObdzFref8O4herKXthSq46fQJluuKphlMc/p+G2ZWntxWoTBh6ujmbWJlNYzmr
	 cM0jDxlUdwgLGcptTmU4OjI0c5DqvHKgUpvWE28bH7g65+oh2rtU/vDxycU4MhISkJ
	 cxpi+kiEudpKKkHe9YGPDBlmC2PcQB/0iw/0A5L6szq+CNi8q8qbngzZrz4RVgrjX3
	 MHXpTPrjCqSZg==
Message-ID: <sashiko-outbox-273650@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] PCI/DPC: Avoid NULL pointer dereference if Root Port
 has no subordinate bus
Reply-To: sashiko-reviews@lists.linux.dev
To: "Priyank Rathod" <rathodpriyank@google.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261216182630.3258667-2-rathodpriyank@google.com>
References: <20261216182630.3258667-2-rathodpriyank@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 18:34:44 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] PCI/DPC: skipping RP PIO ImpSpec Log when subordinate bus is
  NULL
--

commit fbe7fdc8a9b52f3f2a8b93b1a66a1d342c7ee0a4
Author: Priyank Rathod <rathodpriyank@google.com>

PCI/DPC: Avoid NULL pointer dereference if Root Port has no subordinate bus

This commit checks for a NULL pdev->subordinate in
dpc_process_rp_pio_error() and jumps to clear_status before calling
pcie_read_tlp_log(), avoiding a NULL pointer dereference on
pdev->subordinate->flit_mode.

> diff --git a/drivers/pci/pcie/dpc.c b/drivers/pci/pcie/dpc.c
> index e030811a43c78..6fe4ba6d8ade0 100644
> --- a/drivers/pci/pcie/dpc.c
> +++ b/drivers/pci/pcie/dpc.c
> @@ -205,7 +205,8 @@ static void dpc_process_rp_pio_error(struct pci_dev *=
pdev)
>  				first_error =3D=3D i ? " (First)" : "");
>  	}
> =20
> -	if (pdev->dpc_rp_log_size < PCIE_STD_NUM_TLP_HEADERLOG)
> +	if (pdev->dpc_rp_log_size < PCIE_STD_NUM_TLP_HEADERLOG ||
> +	    !pdev->subordinate)
>  		goto clear_status;
>  	pcie_read_tlp_log(pdev, cap + PCI_EXP_DPC_RP_PIO_HEADER_LOG,
>  			  cap + PCI_EXP_DPC_RP_PIO_TLPPREFIX_LOG,

[Severity: Low]
Does jumping to clear_status here also skip logging
PCI_EXP_DPC_RP_PIO_IMPSPEC_LOG when pdev->subordinate is NULL?

When pdev->dpc_rp_log_size >=3D PCIE_STD_NUM_TLP_HEADERLOG + 1, the ImpSpec
log register is read after the TLP log without using pdev->subordinate or
flit_mode.  Jumping straight to clear_status drops that diagnostic before
PCI_EXP_DPC_RP_PIO_STATUS is cleared.

Guarding only pcie_read_tlp_log() and pcie_print_tlp_log() with
if (pdev->subordinate) would avoid the NULL pointer dereference while
preserving the ImpSpec log output.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216182630.3258=
667-2-rathodpriyank@google.com?part=3D1
