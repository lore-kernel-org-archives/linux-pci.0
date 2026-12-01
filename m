Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796126651;
	b=prwyYcwrwBP6x7gMYN7pLQAvHRR2br82lHbMsRyJW5mB8Rct1LLL1IuFP85qVeidZqPe
	 DE7OCdtq7ty55+6t2/3uBlkLnSXclLk55xi+Ko00GxjrCfrSrCcCaYZrPDdx8F7ZmcBEp
	 Yr3NUVzPN0jdVKtu4+zAiZBP2aaYMgM9Rm7acUFiBuJHYM9KWsMYetPf/p2jANHskCVGz
	 OdUivfRYfjYYcLjH34aF4pspPHNE+k0rKm+lbEgFD7XpGmSwQv8IPGnCzVlvqL5W+2RTk
	 9CUINF7E3K9ePf7kI/gQ3f2wO+eWi7R52U6KVlfBFlVgTDtb3yCf/HMfgBH6tp/VR6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796126651;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=Ry/zMjGkp3Z5mNCRKgVbngZIJlHj8jvGM/esseOQDs4=;
	b=hSLTlPEccZhCvg+u+YtbWqC0Is71TMY1z4oao3ALKCxYcUVBaJn8Z6ur42ANYg93q67/
	 Vp4FRdBOmZaNhti+28H1uGygmZL7DJLy1Em7L1nN3ZWPA1mRWSe9NQoTJPFaUZO1xlMu9
	 ooDm9ocG/QdSTe1ONJm8qEymcD0b9Qw2T0Dz+goveawNl1K0PlQJejF1OXanyeNZsIFI9
	 tT9OzLrYl+ltwPaUoNlFieV61AmP41eVgLhWqC74qJFKEeyTgksrimEzZq+5ry1WWihjD
	 +vmDj+UMJ7xFgsQ3zFSfPI/8rT3IxI3MHhrPSZ7Yqaf+8/sEeikjVcV1tFNZf4N1pqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=ZrxRhiXm;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 42967606A681;
	Tue,  1 Dec 2026 12:04:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42967606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=ZrxRhiXm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:MIME-Version:Content-Transfer-Encoding; bh=Ry/zMjGkp3
	Z5mNCRKgVbngZIJlHj8jvGM/esseOQDs4=; b=ZrxRhiXmtslyrLonRqsAXPScWw
	PYKVcIP2+RJPC/3WDvYa66ipTTN1nLq7bOlmmH/sT7Il/Anxtmvn3/S6PZafbSDU
	m8baCAAflKZIIsl3QOZ3onZfHxcc/RaPiH23luywYQi7MScRwmoxzFT/5VLy98au
	Va3Lqc8pkFNX/0ZWI=
Received: from xuqianhui.ustc.edu.cn (unknown [114.214.184.233])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgB34SWttw5rHhcXAQ--.1136S2;
	Tue, 01 Dec 2026 20:03:58 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: mani@kernel.org,
	lpieralisi@kernel.org,
	kwilczynski@kernel.org
Cc: robh@kernel.org,
	bhelgaas@google.com,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	andersson@kernel.org,
	linux-pci@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/3] dt-bindings: pci: qcom,pcie-sm8550: document vdda-supply
Date: Tue,  1 Dec 2026 20:03:57 +0800
Message-ID: <20261201120357.2465896-1-xiaqinghuan@mail.ustc.edu.cn>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:3pYKCgB34SWttw5rHhcXAQ--.1136S2
X-Coremail-Antispam: 1UD129KBjvJXoWxJryxGr1kAF1kZw4Duw1UGFg_yoW8XFW8pa
	9xAF17KF18K3Wj9w12q3WkArWYvw1DAFW7KFn8W34293Z8Zan3tr13Kw1rWFnrCrs7XFy5
	KF4Ykr15WayUAaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUvKb7Iv0xC_Zr1lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_tr0E3s1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIE14v26rxl6s0DM28EF7xvwV
	C2z280aVCY1x0267AKxVW0oVCq3wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC
	0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Gr0_Cr
	1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JM4IIrI8v6xkF7I0E8cxan2IY
	04v7MxkF7I0En4kS14v26r1q6r43MxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r
	1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CE
	b7AF67AKxVWUtVW8ZwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0x
	vE2Ix0cI8IcVCY1x0267AKxVW8JVWxJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAI
	cVC2z280aVAFwI0_Gr0_Cr1lIxAIcVC2z280aVCY1x0267AKxVW8Jr0_Cr1UYxBIdaVFxh
	VjvjDU0xZFpf9x07jrCzZUUUUU=
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREHB2sOByIAjwA8sj

The PCIe driver (drivers/pci/controller/dwc/pcie-qcom.c) requests the
"vdda" regulator for every platform it probes, and the older Qualcomm
PCIe bindings (qcom,pcie-apq8064.yaml, qcom,pcie-msm8996.yaml) already
document vdda-supply.  The SM8550 binding never gained the property, so
a DT node that legitimately wires vdda-supply fails dtbs_check with
"Unevaluated properties are not allowed ('vdda-supply' was unexpected)".

Document the property so the binding matches what the driver consumes.
No DT or driver change; purely a binding-completeness fix.

Found while auditing a board that enables qcom,pcie-sm8750 (which
inherits this binding).

Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
---
*** AI-assistance disclosure ***
This patch was prepared with the help of an LLM coding assistant.  The
author reviewed every line, checked every quoted claim against the tree,
and ran the gates recorded in the send report; the design decisions and
any errors are the author's.

diff --git a/Documentation/devicetree/bindings/pci/qcom,pcie-sm8550.yaml b/Documentation/devicetree/bindings/pci/qcom,pcie-sm8550.yaml
index fb706b139..3e40f1cf9 100644
--- a/Documentation/devicetree/bindings/pci/qcom,pcie-sm8550.yaml
+++ b/Documentation/devicetree/bindings/pci/qcom,pcie-sm8550.yaml
@@ -62,6 +62,9 @@ properties:
     minItems: 8
     maxItems: 9
 
+  vdda-supply:
+    description: Core analog power supply
+
   interrupt-names:
     minItems: 8
     items:
-- 
2.43.0

