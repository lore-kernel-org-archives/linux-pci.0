Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919524;
	b=lg+ZM+3nxfY34QixJpWZBXH3i+gqoWHX0wYUcHZh9EnqES+iHQp8jx5xGe3jhBBaUF2G
	 clEWjUpXU5ubLz8G07zgXhaYnilfD/wjeZw+mZGkdCmAQw8b2N5HmKw1j0QB/6z47kDyQ
	 CiT3jRuAR/EqNOYlouJftMntoxWhkseKYIbJ9+mE6G4fIlH+uoYzfTKLBsP/fb8Ti2Bma
	 z3WLsj8ENrx5l+NOfDkkAuaeTr/miQ3Y5gMF5Bl0OKEiwd6VbfHCNSVc/u9gZuCmL1qhW
	 qkphPvXO6IDhgyBeczTCuU7ZuBREvmYtvZlk0D5xyvxX2pe/J4iR1KQfYicyZ2uWERg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919524;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=VMqH5eBUhfZL8CZJc8lDhhMMkmEgfxNyD3gduAR6u5M=;
	b=dOY3Nx3kBFowLWdhrUE6hcuRea2iwbHf7CPEzGiX73J9Lk7uFw439enNHtgTkCygo9zZ
	 XzSgn0g8sjmIaDChpCRLBzPOKUxuq0u+C4eggQaaA1syBCCnYRcHxOPUOpvW50rwsK6dw
	 0E/jFnY8u18R0GupFZjrnjTGtLr+YR+gabc6WkyfxC3ZeV5RIrAkXGG9ww+d62N6JYSbj
	 yXd4vbzwkickNCsqnRs1oDnvFYLmuS6+LxWS9W2s+otULyOucCzq0xDr8y03FhbhHWfsm
	 7YqWr84ZtyoANAaStf/b697xHnCd6FgnhbagneiVRC0dd6oRtjtFAxcid8IKbipbKQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Wso/SCUA";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A8F9606A31A
	for <linux-pci@vger.kernel.org>; Thu, 10 Dec 2026 16:18:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wso/SCUA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A2F01F0092B;
	Thu, 10 Dec 2026 16:18:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796919524;
	bh=VMqH5eBUhfZL8CZJc8lDhhMMkmEgfxNyD3gduAR6u5M=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=Wso/SCUAEuZufalGidv4tBITn9xyLIzgo4VsQ3kQq6BEszKB0MUQDU0C3QNhrNtrN
	 GrvQzja2L5O15y2sTLDjXd5PKJtNvcG9RgYCBfwdaztZHwEXOw4/E/0Egl7672H5jG
	 TF3zv1ObJDyoL15UdOeDzY+7TTOdfvtCNuakgCHkqUseYI06IS2+wcO5KWMTzXsK87
	 V9PTq66vcrcieZinplpcgk77M6q2QN9J2qllkoEVxFYV6yHgdY85f2XQbhqHmWYSca
	 KMJDMsFfd/yl6mD39yOU1MUz8saDspZIJstnA9x0PSKYJExOvxIC3wkEWhOnUQL5wR
	 vvlc9lnGre66w==
From: Manivannan Sadhasivam <mani@kernel.org>
To: lpieralisi@kernel.org, kwilczynski@kernel.org, robh@kernel.org, 
 bhelgaas@google.com, mcoquelin.stm32@gmail.com, 
 alexandre.torgue@foss.st.com, Christian Bruel <christian.bruel@foss.st.com>
Cc: linux-pci@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, 
 linux-arm-kernel@lists.infradead.org, fabrice.gasnier@foss.st.com
In-Reply-To: <20261208165142.962459-1-christian.bruel@foss.st.com>
References: <20261208165142.962459-1-christian.bruel@foss.st.com>
Subject: Re: [PATCH] PCI: stm32: Add atu reservation for PME_Turn_Off
Message-Id: <179691951969.831230.7982719379879752172.b4-ty@b4>
Date: Thu, 10 Dec 2026 21:48:39 +0530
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


On Tue, 08 Dec 2026 17:51:42 +0100, Christian Bruel wrote:
> dw_pcie_suspend_noirq fails to advertise low power with a
> PME_Turn_Off message because the MSG TLP was not reserved. Thus set
> use_atu_msg to use the generic dw_pcie_host_request_msg_tlp_res().

Applied, thanks!

[1/1] PCI: stm32: Add atu reservation for PME_Turn_Off
      commit: 55784b350e5af19bd55c3b426947bb4460e26f10

Best regards,
-- 
மணிவண்ணன் சதாசிவம்


