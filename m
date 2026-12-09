Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796822439;
	b=qgPJAYjabHJInAgBU+KvylOe3N15DVk8/0ON3l2JCcsw57jNkAVCtNgDs3MbAwU9zmzR
	 JAeywSLbu7hiwJ/I2mJP/4LbjemAf/4Elfp5XDgCoHLBqCml4W8yTq5Fndtj3rSMVrsur
	 PyS3Ui9OCbIN2IueCuIm1UTYqgp6qGiIy3DoI3ahwYWWbI6xW4yGhdzmQ1fuExdwgzq6R
	 K+S35X3RFGWi6TD4G6qaZywgcGsY0Et1JM8hQYexj9Zjl77xQT2XXcV6o+CK/pwRME73V
	 Q+wMMV768DLRIYXZqWrvcLx0AgPbSvaBg+vfj+2EvMTFwLkfqoUlZzRsYrDrDK+thTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796822439;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CVmHJqYeN1nUqDGUUwR+F7jbBDBekNoLSv25JKEOnoY=;
	b=Ji2yHRXTgsCsUI5jNYFBG2vImat87n/Bm4gQWRyZeF4OLu5LkUKB7ilBrTQ4SFCP/JVf
	 /Q0Nv3qRtoTngcoCQsIBJxEqPdOD7qiTWc0EnrwrZ2ucmGoST98PeK6E+++r98soaMqZY
	 dy9hfshKk9wjLO0euQ/RshhgfowAdyDi0E3A4yosC1hXJUIoa7SQAlCLrj21xwph+Epxl
	 ixaPArAVr0kpFGz69XZ5wSKKxk7vb1+dHHVZ56rnMl9gCedt7mhGTJFVvqKCMnd5roVm2
	 Z+SfaxSHDKJmfhecdX2djrDlKWl6jDmPH4RhiPLtaVLRiYzn86iqcOdqUIo+awOOEDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VtI99mgD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E4E3606A31D
	for <linux-pci@vger.kernel.org>; Wed,  9 Dec 2026 13:20:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VtI99mgD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 02B671F00A04;
	Wed,  9 Dec 2026 13:20:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796822439;
	bh=CVmHJqYeN1nUqDGUUwR+F7jbBDBekNoLSv25JKEOnoY=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=VtI99mgDER4iMsLq8BZcZKFlsZjg2JFVdCBqNra8MPHHNI+N4LwMrEcwwaml8Mt8Y
	 kzln9E/mJwnJPHFPXy3hDMSojMFsrIBpfk9yhB8k/Nb2yM3d8YRQtILQxLMu3dvmCW
	 CLS4fWND1fCWxvQCpk8yA/mmsjlHPWRzBgmoWtnI9EFnwO4sopekBS/vX8A1uwjEtb
	 OvyZd8eChyFJE+qf/WINyyCKfE2wy7TZVAs1CXz7WeQ0Aemc44UpLe7Tno1ggaDL6n
	 EKjVEZh2SiTZr/oq1fNuQV9WT6oEeWWKB0LThfgDmt1HbKKhc8c3pZKe3uiMiJBLzK
	 HEjRpo7XB5/pQ==
Message-ID: <sashiko-outbox-258798@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] PCI: dwc: Skip suspend if the 'pci->suspended' flag is
 set
Reply-To: sashiko-reviews@lists.linux.dev
To: "Manivannan Sadhasivam" <manivannan.sadhasivam@oss.qualcomm.com>, linux-pci@vger.kernel.org
In-Reply-To: <20261209130743.619645-1-manivannan.sadhasivam@oss.qualcomm.com>
References: <20261209130743.619645-1-manivannan.sadhasivam@oss.qualcomm.com>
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
Date: Wed, 09 Dec 2026 13:20:38 +0000

> 'pci->suspended' flag can still be set when the dw_pcie_suspend_noirq() A=
PI
> gets called. This can happen when dw_pcie_resume_noirq() fails to resume
> the controller and the host gets suspended again. PM framework will trigg=
er
> the driver's suspend_noirq() callback even when there is a failure with
> resume_noirq(). So when dw_pcie_suspend_noirq() gets invoked when the
> controller resources are not active, then a DBI access can lead to SError.
>=20
> So to avoid it, check for the 'suspended' flag and skip the suspend if it
> is set.
>=20
> Fixes: edb5ca3262e2 ("PCI: dwc: Perform cleanup in the error path of dw_p=
cie_resume_noirq()")
> Cc: stable@vger.kernel.org # v7.2+
> Reported-by: Igor Velkov <iav@iav.lv>
> Closes: https://lore.kernel.org/all/20261114-b4-pci-meson-suspend-v1-0-be=
3d04a13304@iav.lv/
> Signed-off-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.=
com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209130743.6196=
45-1-manivannan.sadhasivam@oss.qualcomm.com?part=3D1
