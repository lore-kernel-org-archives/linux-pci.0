Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797273036;
	b=obBImYzkyciRyJliHkdCYKy0u9QKb4jxoEOHiUxSvlo/wNwFsPdx4W3oIRq727rxzaUg
	 GaDJj41Juvdr2tkNPbqwpJLKGEbL8HNs3ccPNY5oai1oiqv2ybf+tozBq0IgRG3ouSkMA
	 i1sbmcOWOphgr3PLMSeBKg2P/Qre+6yT/xW9CBAWE8m8QVHkQJKXOAFImKbQCvk70T1/+
	 R00fjW+Bhl/4rD4r/gWhLrC3wYOwcUtB+nJzPyqEdWHL1jiAqCV+dJ02bmn2A01mpVejo
	 8mmqjicwFDElzjLM2TRIyaa5GwrWtIC8dur7DNy/WOHJ26O0O+8gxm2XUEPeWsSJZyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273036;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=pwhJkkKNbOn/qqiUty2627OX9mFhl+hyeHjowq8WyTo=;
	b=DJrlJ6j0/+061RKZHaUMm1n2k89e+9aR63AWIdt0ZszkC5Jmm4tlexstjJa4Q6911CE1
	 GHQhQcLJ8oG8Uikc8TZG6l/y6NYkZdyoBtUBU0KBTDumI/vHQ8sxC8ec0VggeasLWeDrd
	 tC0fhrzSl/awc9KKGBBtzBlMrTfkBunW8+FFFaVdc1nEFYssKXT/W1WW7w0/4B60kCW/t
	 1Vs9uHkGtu3Hl96LznOcd2XxPX0eXRXGjnhJoPGpZfN0xHqkjpXpkMyF6WuVyTweg37Zz
	 F44QImbKgDJHVN1Fzz0T9Ua8uiITc3HpA6PH5aeL5wMUpcAHRLvsIth1t9jxHWPc4NA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=p9t8AgOG;
	arc=none smtp.remote-ip=209.85.210.69
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com [209.85.210.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE4E760A6F69
	for <linux-pci@vger.kernel.org>; Mon, 14 Dec 2026 18:30:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE4E760A6F69
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=p9t8AgOG
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-862b952fb06so2594675a34.0
        for <linux-pci@vger.kernel.org>; Mon, 14 Dec 2026 10:30:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797273035; x=1797877835; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pwhJkkKNbOn/qqiUty2627OX9mFhl+hyeHjowq8WyTo=;
        b=p9t8AgOGlvGQl4bVVfaPhmMEuwAIgB23pqtHixNCs1xR+xW/lpoPpkDbCnw8xinE54
         B6+do2CxJXRavOdG6Rh/Zt2gAU8/iNPc1qHetm/nz2REoFDdzd0k/08cjcpnpOAzd/qt
         2iaDYPfVbxQVWGNNtgA3dhj/09gBdDJzG/lFI2C+oDVBm8m8FrTf+yO6qnHT/ZJ66q21
         5OvDX4LrnLfp2CkAD/j+nFx5t2DUC+F5F+9vz4sOSAA1APaIXRlNfysauFuGo8IxIQRQ
         kTlkDaZ2aSjhpXdwgsBb+wsReFYNHiXJkiBH0FGUwrDzcmksIDh+MQwK6ghwI/B77gcW
         6VQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797273035; x=1797877835;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pwhJkkKNbOn/qqiUty2627OX9mFhl+hyeHjowq8WyTo=;
        b=ifFQQ/4mhEhkrfcgC1PQQi2zPXlQwqqxu12a3WlO8UzIAM/9LsNkdH8WKjhjvcWc43
         hIiHgxQkzRnBmHnyiNjMYDHonTm3Wdtw5X1C0D4dt0lqJ3UujVUz5XvsGPn0vUMwwi4D
         pDE2qh3XPxA4DOOk6yLN3D6ulC5cd/5ZXXfO62Ti73WkO1GKwTVHCQiNuFsUlc49II/o
         VYDFfqsfTtCubeYo6Q09akpB9U41qUS2G81jDjGcEHsXLxGjPad9/qPjcyQMTVz6WWHv
         5Pr+Dc/906/DSYiC+k0iKLtnqf9DHFIP6DhWs9GaMqrNWEVj5j4HiY0QUdnwXW4EM1Y7
         DgQQ==
X-Forwarded-Encrypted: i=1; AL+hErEThMJmJ+3aBW4YVKR9ziNquRgevmU8Dd+610cCezMUrMFA9EqE/CImyvYHtL+5FqV2Vx+OkwOwC8w=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Q1crGLzB5JYMpAv6o0/z1yTOePeEWLoseujHCdJDnqfO+Xn1R
	hchwVwHt3lGERUvcz9PUoK4rpFW9DDpFaIX/+DsPDk5eyfUcfiZS/DCzK6L64xTQ3z5rJCeHSK/
	hH8IGicz+1MctFQ==
X-Received: from iobhl14.prod.google.com ([2002:a05:6602:f0e:b0:9d3:b408:7991])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:81e:b0:71b:80a3:1060 with SMTP id 006d021491bc7-71c625019b6mr6798305eaf.80.1797273034624;
 Mon, 14 Dec 2026 10:30:34 -0800 (PST)
Date: Mon, 14 Dec 2026 18:29:34 +0000
In-Reply-To: <20261214182938.3188494-1-dmatlack@google.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214182938.3188494-1-dmatlack@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214182938.3188494-16-dmatlack@google.com>
Subject: [PATCH v2 15/18] selftests/liveupdate: pci: Test bus numbers with pci=assign-busses
From: David Matlack <dmatlack@google.com>
To: linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-pci@vger.kernel.org, linux-riscv@lists.infradead.org, 
	liveupdate@lists.linux.dev
Cc: Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
	Alex Williamson <alex@shazbot.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	David Matlack <dmatlack@google.com>, Jacob Pan <jacob.pan@linux.microsoft.com>, 
	Jason Gunthorpe <jgg@nvidia.com>, Jordan Richards <jordanrichards@google.com>, 
	Josh Hilke <jrhilke@google.com>, Lukas Wunner <lukas@wunner.de>, Mike Rapoport <rppt@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Parav Pandit <parav@nvidia.com>, 
	Pasha Tatashin <tatashin@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
	Pranjal Shrivastava <praan@google.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Samiullah Khawaja <skhawaja@google.com>, Shuah Khan <shuah@kernel.org>, 
	Vipin Sharma <vipinsh@google.com>
Content-Type: text/plain; charset="UTF-8"

Add a PCI Live Update test that boots the next kernel with
pci=assign-busses, which makes x86 assign all bus numbers itself rather
than keep the ones it finds. The next kernel must still keep the bus
numbers of the bridges above a preserved endpoint, which the test
checks with the switch topology.

pci=assign-busses only exists on x86. On arm64 and riscv64, the generic
host bridge driver used by QEMU's virt machine reassigns all bus numbers
anyway, so every test there already covers this, and the test is
skipped.

Signed-off-by: David Matlack <dmatlack@google.com>
Acked-by: Pasha Tatashin <tatashin@kernel.org>
---
 .../liveupdate/pci/assign_busses.vmtest.sh       | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)
 create mode 100644 tools/testing/selftests/liveupdate/pci/assign_busses.vmtest.sh

diff --git a/tools/testing/selftests/liveupdate/pci/assign_busses.vmtest.sh b/tools/testing/selftests/liveupdate/pci/assign_busses.vmtest.sh
new file mode 100644
index 000000000000..773e7a87ce54
--- /dev/null
+++ b/tools/testing/selftests/liveupdate/pci/assign_busses.vmtest.sh
@@ -0,0 +1,16 @@
+# SPDX-License-Identifier: GPL-2.0
+#
+# Ask the next kernel to assign all bus numbers itself, which it must not do for
+# bridges above a preserved endpoint.
+#
+# On arm64 and riscv64, the generic host bridge driver used by QEMU's virt
+# machine reassigns all bus numbers anyway, so every test there covers this.
+
+source "$test_dir/pci/pci_vmtest_lib.sh"
+
+if [[ "$arch" != "x86" ]]; then
+	skip "pci=assign-busses is only supported on x86"
+fi
+
+pci_vmtest_preserve_below_switch
+TEST_CMDLINE_STAGE2="pci=assign-busses"
-- 
2.56.1.987.g2ec0ab4260-goog

