Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797515877;
	b=lfm7W5Zih0JViP4CqVRXxLt05TzfvMz4XcQGkz3KEsRz1eCEsP+iWHCMSMcb6Z34wEFM
	 oK7/TXls5DzmiPpJPFID1SkaC5yiDHrvjIuRZi09m6kOqyFDbkKkMLgcg3vAATESKYHpD
	 tLZSUIcBPGc8cjPHYVCn2sNFz+O3g32lRGU8Gd/rCLY7i/anCQRb3Vy8k+NjUz+hhXO8T
	 2FpwMkofVDlXysZy+8O/4HE6dJ6VVcgNF1eYW0QQiavdLkqUYB+x7GFZ37PuLFsm6IRwZ
	 GNJRL0urZPbt2Q2a/TZLAz1LwO9aAw9bezEc+L8BC8leltgsimKWJhawb0UX/NLh4+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515877;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=Rn0e+3h3jT+KeQjDxPv8HkXTUWvJ10SgPXZCBO9881Q=;
	b=xIs/HWOemm7KKnXPZQYWHACCmO0omK7WUOISjGkfESvMLhCAB225BNLVA4sYYZK4+YKI
	 P2rW1AMACQFngjQO2oVCDVeixAcCFlImQZ9er21JDqPgczxE3vs4UGfoDktOqpT7nig0Z
	 QRfpXaTqicjZ2uaSn/zJaToFXAdGI0wmWlqhGpR2AY35JjfzNVY4YQGHYTPHp3LkBQmRM
	 R4d/J3XAzghjpfgLu42m/2x1xHAnzaPMBcxHKMom2V9cbHV13XYUXWl+RydhqtX3xJY4b
	 FgnYfnJBCBbvleSOqLy0v2ovgay+5SzTw19eMnH8egW5W75J3IHtrGvEUMTKXNe+mLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="WzNpDJ/J";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A10A606A31D
	for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 13:57:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WzNpDJ/J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A43CA1F00936;
	Thu, 17 Dec 2026 13:57:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797515877;
	bh=Rn0e+3h3jT+KeQjDxPv8HkXTUWvJ10SgPXZCBO9881Q=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=WzNpDJ/JGriQrl6SwFihTN33YSOPulgUHMU/qgLhvFkZ5qaGLQxUSOI34eFSUOmZ6
	 2C2IMV1Ya/70/oWZsLqw7RDCYd/d4LRPaoCXS0gVWo+uIVidjs8CfyZF7sFTBDs2JN
	 MIve29AAJ9oMebOV4ftRWRVHQv0oLXU96kare23RWXvqe5cArMgx4fpH10TXdGzb8w
	 5pIgJYbrX2nJuDViVBVf+CAVMVZSCaisN6EJbuQWU2RHYbRaP26Gixd9dZfHukZobf
	 stFQQSuLUHeOPX6WPdX7Yc1wsCQ95N42o6r/TX4pxL8UXHTIxpzht9zkSIMN1FCVBM
	 g1mIW1v21qCeg==
From: Manivannan Sadhasivam <mani@kernel.org>
To: Jingoo Han <jingoohan1@gmail.com>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, 
 Radu Rendec <radu@rendec.net>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261210-dw_pcie-msg-v1-1-7022489631ad@rendec.net>
References: <20261210-dw_pcie-msg-v1-1-7022489631ad@rendec.net>
Subject: Re: [PATCH] PCI: dwc: Fix extraneous '\n' in dev_info() message
Message-Id: <179751587427.107788.16618835486840532338.b4-ty@b4>
Date: Thu, 17 Dec 2026 19:27:54 +0530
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


On Thu, 10 Dec 2026 22:13:53 -0500, Radu Rendec wrote:
> One of the dev_info() messages related to fixups has an extraneous '\n'
> in the middle, which makes it look ugly/confusing in the kernel log. It
> is also inconsistent with the other messages in the same code area.
> Remove the extraneous '\n'.

Applied, thanks!

[1/1] PCI: dwc: Fix extraneous '\n' in dev_info() message
      commit: f1b79ee50f789c897fe4abb2bc01de3c09465a79

Best regards,
-- 
மணிவண்ணன் சதாசிவம்


