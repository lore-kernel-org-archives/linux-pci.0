Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837603;
	b=4QWCtnT0nXLyxEWswNwLdxQchxruKFvKhIuya9PrKi1k0wVPoOBzxVq2DALLPuApp1/i
	 QCGLCfRtOqLdLzw7j2XUmyWIqVzs5v3PguS98oR911tuwKo6rMFxHTt0xIpM00E9j+pyy
	 PEMoG8981ZRr5nLM6B73ruyToiRt4xjFgAIJZBv26k803P3FdJTwdYrHajp2FoBYNb6kk
	 SpOx80UvAK/Eq/m2VogQqBIMIbre1WQDVUFHtoldPKeRcMJqOycbewguxisqRcF+gM3fv
	 on0O5ZoMA85gxDJOlQhiALazbch7JcjR8yzOqhHreF3HDcZjiWyQavePQe20Bq2HHKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837603;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=VB7ww/q4PoJJ31m2h1rpTt30pGraVaxkQM0jF+sW/pQ=;
	b=Y+0FL8TyAZBhajpnvJDxZonj3T7Dw19LpvauNZyQf/hP27VwMCeEYMAoFf+fBbdQqIUb
	 0Roi4Jv0X/FHjell8ogPIDHS5Y4PAT8urJYlQ2vAk7tI3LxJcIYRPXmT1WwfhGkejZI0Y
	 ij9BlXxZJtO6ZR6ePfiZf9Dfj7Uk3citZhB2Tq/6T84tv3A9Bvk26j4X+Bi5AAnQjGwga
	 xL7RoOdv/2v/qbm0rNrBSWD+1s1kjQmAThPQeGefDBiIkC7vl8p5jZ9OK9JRujjS/vAHD
	 vq2kRJkewfMWEqt+5F+qRK+FhIWZlElTBJlpq9rQwj+6wmU/BkjjdBTZ/agX9gLhvJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aLZSp1kO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA40A606A688;
	Wed,  9 Dec 2026 17:33:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aLZSp1kO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 765531F0092B;
	Wed,  9 Dec 2026 17:33:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796837603;
	bh=VB7ww/q4PoJJ31m2h1rpTt30pGraVaxkQM0jF+sW/pQ=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=aLZSp1kOyP6rbJZyXE5EFTGttCm7EXel9GscthLjnUhpH5j8DW/uNOqHFNeBXit9M
	 yUhsM/qIOi9DGmi5a/STNouvOO8lRXqFgfCgKWlv2St6lsfZmgMQDV6DlHUxAewFCV
	 iRTPV4fVwcOL2T1yp9PA7Uxe5LPvtzN5dj7fT3nwJvHtCESSHnPE04N+l7yXUEENa+
	 u11zFtMNN3fRNfAiCMPVAGxeGa51mdF/IdexejvRu+UkEFJc46tvyRdm+Wk0cHQ+FI
	 J1BccurWqa+FAyWNoz52GKWgaYT+HO7i05Y07uJh5s4dopm9vvJW4vrpzA5Sk1fcj3
	 msjnjHr25vrTQ==
From: Manivannan Sadhasivam <mani@kernel.org>
To: =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, 
 Jayaraj Devaraj <jayarajdmit@gmail.com>
Cc: Paul Walmsley <pjw@kernel.org>, Greentime Hu <greentime.hu@sifive.com>, 
 Samuel Holland <samuel.holland@sifive.com>, Rob Herring <robh@kernel.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>, linux-pci@vger.kernel.org, 
 linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261201191158.34811-1-jayarajdmit@gmail.com>
References: <20261201191158.34811-1-jayarajdmit@gmail.com>
Subject: Re: [PATCH v2] PCI: fu740: Disable pcie_aux clock if reset
 deassert fails
Message-Id: <179683759883.687836.17509054155234043473.b4-ty@b4>
Date: Wed, 09 Dec 2026 23:03:18 +0530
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


On Wed, 02 Dec 2026 00:41:58 +0530, Jayaraj Devaraj wrote:
> fu740_pcie_host_init() enables the pcie_aux clock and then returns
> without disabling it if reset_control_deassert() fails, leaving the
> clock enabled on the error path.
> 
> Disable the clock before returning the error.
> 
> 
> [...]

Applied, thanks!

[1/1] PCI: fu740: Disable pcie_aux clock if reset deassert fails
      commit: 9779dddf67cc6886d556504c7250cf0e95a1a963

Best regards,
-- 
மணிவண்ணன் சதாசிவம்


