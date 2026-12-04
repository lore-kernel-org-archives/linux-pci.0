Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796422969;
	b=dV3YpzpbLusCBUgMiMLjcvBVI4w09AUjJJh55RKp9II4uzkNk9ppN+rw+2JcWO2iEQ58
	 idC4yQETJbDrTQ+19NWKuhY9wR6XP8xL0XK9u7tnSLtlan+lv+KmTKkhyeH02zJi6ltO0
	 RJyVl+fz8RKkgxQU997Md4cKPGCfNoY9I9dg0zq8TYKRPD/XhULKjCV5AWabjQh5FLfAh
	 tGMu2UK0iq/tUworMdj5FUgGYXJ5W2HA0gcmpmCf/5QOdBuMmT1hUfKbx7Z8EiKAutRNo
	 4QM9dbNPVfH7rzZKDNsP2K9q8Z6lonxbLbiRfNjzRkars3PTQWI8J2Tj0B1sPm1uLdw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796422969;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=UUYHi0U86N2FbjxZNkMxeXK0M+RDXoUdFlp5RZwqHtI=;
	b=ricATT3NFE0dcEpUroHKd+H+6ON7r7VwciJSJBgTauzSpZBoSuGAxGOYhnpQ+N5hVyMe
	 zc8mvueYcarAphJwvtJOyAlO4MQC3Knsg5qJ9J/a5CoNngTkBLBCdl8t9U3sBBSL++87H
	 KZ6YZM9yMmBHfg4HsMcWXfZUllgQyVAvvRKUqeUq+1HoBn2XURFeSgP6gnFlLFoLCSuJI
	 c8f5GH1zCWzzlt+ICsTSslKWbh+fMerVPE3xABLSep46vkaQRWW/ig23QYJ08WHZqt/yO
	 wL634CMunaCMTJHF13w+P9km9kykFLBhBQp4fYY5NogBxZKyUq9wQx+NJzF58D1hMng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LqYRVJtR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93612606A68D;
	Fri,  4 Dec 2026 22:22:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LqYRVJtR
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796422969;
	b=NvWJ0I23OdJgzkvch3/I/02Yf7hbfBpKxH5T+lhINd+9GHuXqRop+K+gh8p+j2aQeJNe
	 /Bo0mYBs5KCpWu+VVL5BFSjS0v6Cy8F8KiY18G9IUecmPPF8xjB2TV9a3i+F+yJ3qrcek
	 i3kdPHlMaUX6RwBNcUZRfYnK5tDRuCBMXZx7te0PD60D/Uwlk3ghRgzpoD12TOxgPeLp2
	 Hw3BwuzMDQkF+qAfLW4Eb5A9QNcPX7xtlFOW/C0ohh12zdWw6Ipm0W6qjiL41xpDGlCJT
	 KUR7jwleVyIciIe2PEA7jvZhN21FzKsCOW93MK/m3+K18wyAK8zCi48katoLFnOazHg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796422969;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=UUYHi0U86N2FbjxZNkMxeXK0M+RDXoUdFlp5RZwqHtI=;
	b=czt3BtqY//xwGe4+edoebKgqpWtaAlchqn1nhLk5g3Sww80tzosIiqAyrnTfndxAu9iF
	 Jl+H5/RzMUNqt9pOBT38m3/q1ysUryBOHOGW8clkysD5O+9zNOStQbw7x/sBgD+R/FhHT
	 rcTO9gJnpzptMKYpd3+Vk4uHmffzKqtEJXR8yGPH46xSjb5STiCOlBky3+OBINu3T+pnl
	 dkDfrkje/HrUNkDWpZ701UT6O/bew7KWt69w1/FfbEGVTVP6zL735hVhACasm3mY4Nthz
	 NjF/OUo/uJGXK99yFDn9CDIaNab1V/k82IkzLs6i8XnYLvHKxDuqyxoyQz+FFmavHEQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5A11B1F00A12;
	Fri,  4 Dec 2026 22:22:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796422969;
	bh=UUYHi0U86N2FbjxZNkMxeXK0M+RDXoUdFlp5RZwqHtI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=LqYRVJtRMIWvs0v1IpL2/gAa8zYIbMTVnsLzQccL8xvMMyNxNKKXLDZvfzrVfuHo6
	 d0PanO1j+7j//Z6oRItOysy0srR45SUCh7MmQGKLyX+uV5NfvYFe4SFOYumwl5eWpT
	 QnEF/HYxYoRGUyXFrC5Wr5oGdKwsNwSYAiTjCI8Gu/ruQjGc7maNXXrsHEN13s9b7h
	 oydnuYAAQVAqeeIbdv0p9QUDZJyPrvPzS8OhBhi8/EL5q6Tp1wayrj3VFQyocuppqr
	 y95AcTCk3HJ1flmd4F1j2CHG8EVxi+RVdhxhgz8q0nE4dkX7WdoLobh5cbk58mKSly
	 OCtJ02pcAyj2A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 837F1500A7;
	Fri,  4 Dec 2026 22:22:47 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Sat, 05 Dec 2026 01:22:50 +0300
Subject: [PATCH v4 6/6] MAINTAINERS: Add CS7542 PCIe support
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
Message-Id: <20261205-b4-cs7542-pcie-v4-6-6d0101b281b4@gmail.com>
References: <20261205-b4-cs7542-pcie-v4-0-6d0101b281b4@gmail.com>
In-Reply-To: <20261205-b4-cs7542-pcie-v4-0-6d0101b281b4@gmail.com>
To: Manivannan Sadhasivam <mani@kernel.org>, Vinod Koul <vkoul@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Fil Dunsky <filipp.dunsky@gmail.com>
Cc: Jingoo Han <jingoohan1@gmail.com>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 Krzysztof Wilczynski <kwilczynski@kernel.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Stephen Boyd <sboyd@kernel.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>, linux-pci@vger.kernel.org, 
 linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796422965; l=1340;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=UkNEp3aTxpqmCVLytwCu3R3LsqauciH/R0akRPMKUaA=;
 b=kiA41e2sX70Mbe6XfGV+S+6ZS09YXKbuN/5cSe0yNQXaLFBjCb++aoOTa+tI0HrwqQ2itsGO2
 ExRyTWyjvtsAVdB91iUHF3mffpH3u3fKXjQG9PELj1b+F9srPuQasHV
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=
X-Endpoint-Received: by B4 Relay for filipp.dunsky@gmail.com/20260930 with
 auth_id=1085
X-Original-From: Fil Dunsky <filipp.dunsky@gmail.com>
Reply-To: filipp.dunsky@gmail.com
Content-Transfer-Encoding: 7bit

From: Fil Dunsky <filipp.dunsky@gmail.com>

Cover the PCIe host, SerDes PHY and their bindings under the existing
CS7542 global control entry. The shared clock/reset provider and reset
specifier header are already covered by the prerequisite series.

Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 MAINTAINERS | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 703e95e83..8921c91a7 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -2949,13 +2949,17 @@ F:	tools/perf/tests/shell/coresight/*
 F:	tools/perf/util/cs-etm-decoder/*
 F:	tools/perf/util/cs-etm.*
 
-ARM/CORTINA SYSTEMS CS7542 GLOBAL CONTROL
+ARM/CORTINA SYSTEMS CS7542 GLOBAL CONTROL AND PCIE
 M:	Fil Dunsky <filipp.dunsky@gmail.com>
 L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
 S:	Maintained
+F:	Documentation/devicetree/bindings/pci/cortina,cs7542-pcie.yaml
+F:	Documentation/devicetree/bindings/phy/cortina,cs7542-pcie-phy.yaml
 F:	Documentation/devicetree/bindings/pinctrl/cortina,cs7542-pinctrl.yaml
 F:	Documentation/devicetree/bindings/soc/cortina/
 F:	drivers/clk/clk-cs7542.c
+F:	drivers/pci/controller/dwc/pcie-cs7542.c
+F:	drivers/phy/phy-cs7542-pcie.c
 F:	drivers/pinctrl/pinctrl-cs7542.c
 F:	drivers/reset/reset-cs7542.c
 F:	include/dt-bindings/clock/cortina,cs7542-clock.h

-- 
2.53.0


