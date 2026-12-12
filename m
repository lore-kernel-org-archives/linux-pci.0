Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797063594;
	b=NVfIenoAarky8NyHGXmGo8VcZ7E5vnWApqArEfTdTpDB03NlAXdw5uCWu2hV4h5F4Yv+
	 rVQFoN1M6XLX+eufW8ANeHrIdfGA/fo/FF9NErUp5c2mh+kT/Pxycl99zLIVR4uCIq5CY
	 PpVSe0KkiW5OSShSWbcP7ZR4KlEMjGHzMyUQUVi3ULLmKfnvZ6Rfw1z74Kk1qX7cWNn8u
	 kYy/QzzcAq/mCVIqeDehNfdamUOsG6alx8JZpNt8M02uMuIIDvZ6WL9g+Naq6QfXAHyM4
	 mCceXXcVH5zm5Olx+LPTIH95yf47hvQ4ZbkOhH3vd8vWB4N49k1UuFx8FMbVT7IciSg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797063594;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=v69o8kgVBQ6yo/HH5lhFE2I3YFGc7fizI2/c1h0v7tA=;
	b=TFS7Bh/Kkayw39zGRR3cYD/zB9NvbKMUeooUp59naVHWMuB4XDmfNyBqUFg/IXP39hYB
	 h8OdhZfbtLgM5PaSybwlzhAHanKJI9mKIXnT90gp+mkXFWXqpnlIXTVvvIC5LsUzu7rfG
	 KI/c7F6+1DxV3PAYQSOEhxY8cP0PPdc4UpoAL/Z63wAX1dw/rFJrMjO0hbiquM2EGOfTW
	 3BSRejwpWF93p6gI8DoycC9AmbFmyVMEWIVSVQ4BhjbGry3teLzWTkbDVJAV6RiC6TyCR
	 YyNe6sNExI4Ln95vpLIUDCm6l3YXdw+aVDhMEaajllVfPaqyBMoxCdFmrpdNzNLq+Tw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Awgm801H;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5729606A69B;
	Sat, 12 Dec 2026 08:19:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Awgm801H
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797063594;
	b=zq0dAXaCi7PbOZlLHhcVSsSc9uVEtQ/y9URTu1fpH9W6J2g7w0BInbkDlCqD42X1nbeQ
	 tiHSi2kCCbznt8KsNxj7pZlP5JGnOTP/r5mqoimyIkFxCEe8VNBxdG6TThWJntHB1pkhq
	 eb7A04XuksZoqTlbDUJx6ER9t8HnjtL+AdWDS9M9rVBv+nAAfEtaQ1YmGIgBcOOJQJvXJ
	 LyQRjjEt4q1mEawkW7ygfwAbMk8E/r6s8GhXrGgxezhRhvKcVJvPaBx1aDrEh9WCM4Mrd
	 YTVbXEkMb8DeJHOJYpCLHSEiKAFINSNyiJVaqCPWIsbS2orncaEsSlcUv3znTOdMnHA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797063594;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=v69o8kgVBQ6yo/HH5lhFE2I3YFGc7fizI2/c1h0v7tA=;
	b=2i22FKyeK3SvaFxNyiLvSCLO2MenWuGEhak7T/7Vz1648unvZOkfXtbVKURNBb3V8b7Z
	 sLL5q77cBNdM8khY2efFAX+fevMNvr4lK41QlkVjNEJ8rtUQA9+jbH85htpxzfmWJGTTP
	 gA0Wj5sG4EFQfEM1H5WUzK7kieoMWGGfyrdRzfo+zJehxOEQXz6/9cLV3KQpPSNL+QceP
	 yi+Ij1J1LygFsW8ZEIZIU2YaqGS66iezGmUOs99EM7yLu0HPj2di+pU9H1h0UF3dvz8uC
	 Q1rA9X0VpfsBea1gPjtEYQhaAvr/pKFQeybfrdxpB2GSkRjAcf3rgYGcKs6Bp39TZFw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4A9731F00936;
	Sat, 12 Dec 2026 08:19:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797063594;
	bh=v69o8kgVBQ6yo/HH5lhFE2I3YFGc7fizI2/c1h0v7tA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Awgm801HBPxztWjPHl3PQ2jf/+RiymP2SKDTSs6J8/unpL4IkHsNjTUxaD8uTTm10
	 RgIcsy+eSTBs3GQnhcuymVguZxpmnwRsjm/mxRXLYWZrcRCOwyfvqIrwlETLm/aX+Y
	 nnz2zwBp3DTktKxGwHc+wVJn56C2BRzC1ycP8GlEyAn8CO1xDBpOqwNhKuctXNIyW+
	 ySL1E8OP4a+bTk0GrdtyQMpAjZLD9e7vkqXkCuBUQInpUAqrZkJtphu18Bmt0wpTPH
	 gsKpvC8KqSJv40rwcA0QJ3HZ+aaixJBxmRcjmd/EQRpeh7XezaR37aEHRQin/2Gd2y
	 Koj5v3Lp0Gwyg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6085A52D53;
	Sat, 12 Dec 2026 08:19:52 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Sat, 12 Dec 2026 11:19:55 +0300
Subject: [PATCH v5 7/7] MAINTAINERS: Add CS7542 PCIe support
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
Message-Id: <20261212-b4-cs7542-pcie-v5-7-896fa694d6f6@gmail.com>
References: <20261212-b4-cs7542-pcie-v5-0-896fa694d6f6@gmail.com>
In-Reply-To: <20261212-b4-cs7542-pcie-v5-0-896fa694d6f6@gmail.com>
To: Manivannan Sadhasivam <mani@kernel.org>, Vinod Koul <vkoul@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Jingoo Han <jingoohan1@gmail.com>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 Krzysztof Wilczynski <kwilczynski@kernel.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Stephen Boyd <sboyd@kernel.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>, linux-pci@vger.kernel.org, 
 linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797063589; l=1020;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=mZ7bho7la+q4LtYkXWIM34zUr5L9AAyTLYRonyayyhs=;
 b=Vkf8eE/bPVgVTj14fUQ4nWFf2IkRT2bWysaoz2ZjXXUXL6lpGfjE3dKw9/VkzA5Zgteqywoky
 nzZwqzC6rxBBR7YkAQMSXjQVoAp8dI/F5Yw2Qr/ak+xyQ334RxKVXwD
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=
X-Endpoint-Received: by B4 Relay for filipp.dunsky@gmail.com/20260930 with
 auth_id=1085
X-Original-From: Fil Dunsky <filipp.dunsky@gmail.com>
Reply-To: filipp.dunsky@gmail.com
Content-Transfer-Encoding: 7bit

From: Fil Dunsky <filipp.dunsky@gmail.com>

Cover the CS7542 PCIe controller and SerDes drivers and their bindings.

Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 MAINTAINERS | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 2f49dfb82fa2..a1e15ec97979 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -2949,6 +2949,16 @@ F:	tools/perf/tests/shell/coresight/*
 F:	tools/perf/util/cs-etm-decoder/*
 F:	tools/perf/util/cs-etm.*
 
+ARM/CORTINA SYSTEMS CS7542 PCIE
+M:	Fil Dunsky <filipp.dunsky@gmail.com>
+L:	linux-pci@vger.kernel.org
+L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
+S:	Maintained
+F:	Documentation/devicetree/bindings/pci/cortina,cs7542-pcie.yaml
+F:	Documentation/devicetree/bindings/phy/cortina,cs7542-serdes.yaml
+F:	drivers/pci/controller/dwc/pcie-cs7542.c
+F:	drivers/phy/phy-cs7542-pcie.c
+
 ARM/CORTINA SYSTEMS GEMINI ARM ARCHITECTURE
 M:	Hans Ulli Kroll <ulli.kroll@googlemail.com>
 M:	Linus Walleij <linusw@kernel.org>

-- 
2.53.0


