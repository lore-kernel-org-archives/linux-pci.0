Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797192392;
	b=C1BxvZjQvUPBjexgXf9ifjArIA6ifwk4afT8P4MPaodL4oszlQ4nVtRX4TDk+f4fAt4r
	 Nm/EoseNu82K1t/jjY+zjTz3cQaC1v8XPa9nVNi0ja++KRSaOR6BJf5AaihAhIl1RXb3F
	 fQuyrRjCbWTNuxV399WOkDHwOtK0YXeqKMKfjZbWjhax69hnDlSduJMPzY6PTIr44RlBt
	 BJUq0N+mtuOaLlcq2mbv+3L1DknBj4zoqit3ZcFPa+RRI1E2a9wwbotl38o7WiwetP2yK
	 pFkXCFMH/H+qEGUKZCsTfJoNIx5eFo2NbMIHLDFm0CMrh42OSsZf/61Z7WLopzyZFag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797192392;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=/q76H4mMswiykB5Dv7ev4BERd7sIfB3KAgyx9m4bm0s=;
	b=uIWEY6KOyJaE2Yd6wLNtqEB6I9grWqHSn8lmESVASSW2b3RuUKa99qkyGwDqC5F+Niiz
	 ngDnTUBLkuyB+27ANzVmmMJiI2prSacOSS/7r38stBx1HWfB/HEp9oNkGnGPLwTuPG6Qb
	 xmwpNREF1kNDdF9dt/J39qkONlIoEy46dqVHe474Zeko3mnAupaDWqSnReI9gUIRryvTS
	 7oHtLiyw+JL8ZVD8AFjguds+/gedlO9NU4wrIQBhL7nTZOmqXKUKAgLHvqAdwSfJRWsWC
	 Fme6Hb27E23SgFkxFuXZjH8+xCH6q3gcPjc2DIYqNQzjsEwviJwfe3ZvE15GJs40xvg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UVMdmnvC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45407606A31D;
	Sun, 13 Dec 2026 20:06:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UVMdmnvC
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797192391;
	b=NPZzi+nAcObnEXkRZN/h/Np1CoqDJo+MxGqQK+1ObexcCI44oWUQJ7TVMfY/FP+kSsIS
	 blwJhfD5jpPw72nWmHKrnX2LFjQugX6k74NDlQ9oILCvKCcIZx8nDB5CTW0zVNDNB5To0
	 985Z9mmBlumkz0BgIcGx5cyHSPAFDV0jM6n/+BAKJ/ffz8nbfqr58Xa28QZGDbvtD8yV0
	 RaWaDCLkn6CzCb6lSqm3YLClba3C7jZRdQHpv4qTWcrP352J/KvxncdK+V0UGSyKo19nb
	 FEMoNBRZ+rVB15v7+ixE5KYPt6FfbLMq7ph3507NynvK1enA1FcmXYasL6eUL7Qgulw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797192391;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=/q76H4mMswiykB5Dv7ev4BERd7sIfB3KAgyx9m4bm0s=;
	b=uLI5L3wNWhw9GUqs2ynxMSANWNhjXfEUQIwmdiGvm4U3uz3v2QyJ9PCbXdo44iNmr7C9
	 z/JF8nTsVFl+zOWgYUfTz/4yyznC5CO3o6d9OGNvta0pu/lMH8iHkWhKydrGnlAAvkik/
	 S6q9VVf15qSODR5f+y5uTpfftmj8kdc/hHCw5dorc0bED8HHdqVsjUsE52rQUMd54jSoH
	 hd+/J2BJVNQBsdBwnmNWADEMjmdNa7DlH7+myXLsf7bFSUNQWMwZdM8JpQ6EQ4DDYF5Fy
	 9xHQzoSxTXm1VAOMwNgVxey40NsOOR+JPI0w4ArJbuVC3FHyHx/XQaOizCrxq9y9JsA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 419C01F00936;
	Sun, 13 Dec 2026 20:06:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797192391;
	bh=/q76H4mMswiykB5Dv7ev4BERd7sIfB3KAgyx9m4bm0s=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=UVMdmnvCgdvZbF1zKfbDVn08KIstCHnS4IXqJqOlapaf3xTvVMBnnoyAos2hDv0eH
	 7/Biugo71VtnBR5WbdwN1la2LgSnX7poZB6x/i/cW+8qzELXKsxJ81JMteqSo7mBDY
	 v5ZhEOO6M48B0bkNLoOcQ5OHRCCMp6cyTUqoWaWVgh+f69eIzy7JjFQmcvO4WsWtt5
	 BJqianWHwrby/gcgLxldIjlcUpGWUKauF2WZsIwL15JtDPM2gDpZcynTzhb14piTQT
	 UcBe0j5MMmvVRPTv7clgf6YtymPs7xG4dkd5dS7/HSUWSio6IyK6/eXNq+ELo9Jlu7
	 N9tsNiT6+EepQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C0F415367E;
	Sun, 13 Dec 2026 20:06:30 +0000 (UTC)
From: Han Gao via B4 Relay <devnull+gaohan.iscas.ac.cn@kernel.org>
Subject: [PATCH 0/2] PCI: sg2042: Disable the Completion Timeout on Sophgo
 SG2042 Root Ports
Date: Mon, 14 Dec 2026 04:06:18 +0800
Message-Id: <20261214-b4-sg2042-pcie-cto-v1-0-2135fb251015@iscas.ac.cn>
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
X-B4-Tracking: v=1; b=H4sIALr6HmsC/x3MPQqAMAxA4atIZgNtrD/1KuKgNWoWlVZEKL27x
 fEb3osQ2AsH6IsInh8Jch4ZuizA7dOxMcqSDaSo0aQNzgbDRsoQXk4Y3X1ia5euUk1trO0gh5f
 nVd5/OowpfalQvOdkAAAA
X-Change-ID: 20261214-b4-sg2042-pcie-cto-79d830654998
To: Aksh Garg <a-garg7@ti.com>, Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, Chen Wang <unicorn_wang@outlook.com>
Cc: Chen Wang <chen.wang@linux.dev>, Inochi Amaoto <inochiama@gmail.com>, 
 Han Gao <rabenda.cn@gmail.com>, linux-pci@vger.kernel.org, 
 sophgo@lists.linux.dev, stable@vger.kernel.org, 
 Han Gao <gaohan@iscas.ac.cn>, Jingkun Zheng <zhengjingkun@iscas.ac.cn>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797192389; l=966;
 i=gaohan@iscas.ac.cn; s=20261021; h=from:subject:message-id;
 bh=WeeklDyTcvzwER2fEsa3jAYrtwSKZNV8LrNaNjk0t+w=;
 b=6EuVGFR6LPNUFBoE9xLAHFGpL/1Jhv3i/3ihHIRY4H+7iaGoj9hdpApwkgWEi4LL9pQGF9elG
 KbKnpKTEOB7BXkSABEKDJ+inYKZIVc0mJcaJWlIofcxzjwymkB8r5mr
X-Developer-Key: i=gaohan@iscas.ac.cn; a=ed25519;
 pk=J8WHEK3filS86QaCaIHDGafqhxKyQ4K7+vFgRirTIiY=
X-Endpoint-Received: by B4 Relay for gaohan@iscas.ac.cn/20261021 with
 auth_id=1262
X-Original-From: Han Gao <gaohan@iscas.ac.cn>
Reply-To: gaohan@iscas.ac.cn

On Milk-V Pioneer v1.3 with an AMD Radeon RX 6400, the SG2042 Root Port
records Completion Timeout and Unexpected Completion errors during every
amdgpu PSP memory training, and some boots hang. Patch 2 has the details.

Patch 1 adds a Cadence host flag to disable the Completion Timeout on
the Root Port. Patch 2 sets it for SG2042.

Tested on Milk-V Pioneer v1.3 with an AMD Radeon RX 6400.

---
Han Gao (2):
      PCI: cadence: Add flag to disable the Completion Timeout on Root Ports
      PCI: sg2042: Disable the Completion Timeout on Sophgo SG2042 Root Ports

 drivers/pci/controller/cadence/pcie-cadence-host.c | 8 ++++++++
 drivers/pci/controller/cadence/pcie-cadence.h      | 2 ++
 drivers/pci/controller/cadence/pcie-sg2042.c       | 1 +
 3 files changed, 11 insertions(+)
---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261214-b4-sg2042-pcie-cto-79d830654998

Best regards,
-- 
Han Gao <gaohan@iscas.ac.cn>


