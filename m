Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797273037;
	b=MC+D0XlPs2diesvDRmuAmWofpWanmosMV12NYR5AGE7svOlEgiW+VIREIh/x1Hwp1gPs
	 uf2ex5w9sBsWJdW/GTgdcgbM6yfHOd3afw9m82kboYSlka1x7NnmuR6Ciqr5045K3zO4i
	 e18kEBqVEfVt1ZrorrYGlMY15f3u3CEjpoRYBcdEIhcKmn71YRXFnbRqz1LXMG0/RVqPV
	 oXTX47ObCvOXK+L8+bG/kZpXqmNRY2hzz9b3fltgD2w/1yqHgbduKEVSpPd+w0Y32RS2s
	 94lTSJMCP8hXyqnrjerUpaZLkVzO+8luV3Ce+hSn3BbJFYGSZ4lnY59rxK1jgzMGN2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273037;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=9yGCWf2QLjCTbkYr811++oGyaNAQiuc+stLIJdyqqmc=;
	b=jD3CZxVfO8LHunpQspz+0/MpTO9vYvo6njMuqt/HntuVQpGaNOoXTcVcucjU8Bwl7MWq
	 FNwjdKFOQV576cl6fO/J+Hml6O1GCsODsHv+N1l6DLHFw3LaicLpqlea1dkX7XvmqpCsT
	 FDrny6DmmatY3P+zzuaR0qmeiBjcFAsm8Uq2QWMVpx5H8Y6pJeGQwgaLvLlhXu5G0/tsK
	 jNpotabFf2tbx2cQDrtv3BuG5hJsTIo/M8bzBVJ5kk8hx3IB4SbvWR+VW6q95fXwc7cBC
	 PLzHDjuWiCXcDEd5K4tdcYcp1KX/G2QGcN+hqQrWxuuuvyFyLbYhLj4EsFLizCO2zZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JPUFukYy;
	arc=none smtp.remote-ip=209.85.161.70
Received: from mail-oo1-f70.google.com (mail-oo1-f70.google.com [209.85.161.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E29E60A6F6B
	for <linux-pci@vger.kernel.org>; Mon, 14 Dec 2026 18:30:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E29E60A6F6B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JPUFukYy
Received: by mail-oo1-f70.google.com with SMTP id 006d021491bc7-71c7a86f81bso817273eaf.3
        for <linux-pci@vger.kernel.org>; Mon, 14 Dec 2026 10:30:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797273036; x=1797877836; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9yGCWf2QLjCTbkYr811++oGyaNAQiuc+stLIJdyqqmc=;
        b=JPUFukYyqLr3dFqX0o9lrqXyE5+RIfTp8ZqyhWolRN1RHFyW7dyoepERdX9XPPVKbs
         g6LBDAfvZqpIwyuoLHlp64C5/lu5CedB+2bM3btXqjUc8W3bpnDXuf/3kO5iW8d63TWT
         P02eDVol6eDzFm53k5SS27qcEVLUz7zzOrCvb52vPF43PGw89bO8R9ltTjmUhBaXMWfw
         029Hhmla2OW2yVyNe/TCgDUjHddK2iHtuGHgkD9WDX5qV3tAm17dktBn0XmDvVu7A89a
         9CsWLfnrq54a5tgyWdzJlZHEOzRjNlBoAijCuzUsw7IDw58rKTjGB1YqVCnmyh6Gxm/L
         0GUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797273036; x=1797877836;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9yGCWf2QLjCTbkYr811++oGyaNAQiuc+stLIJdyqqmc=;
        b=wB98EGHAIZ06m4ZSyVOh33noB3DAMqWhaoh6oSwIzxp3VLx9sdghg0dfLPvQ+GAqHZ
         wQKacn/wv9BzLxBIqVufUrGm5H5p2QjEDxCjMasx4QlT8hGQjd0J0KIsc9+YDdNpi7rn
         zTZHg/ba+Ea6vnLii0ANHWJW/GG6SYk1kjUOTXXBtOgVg6OOKUvcWJca6F3C+I7jFqZV
         BS79fYidv5HWT10y2WS01iBJMbF5W/z7VYjHjvHr7eVd9/Z8Nq8jSos6CyRl9TGhSe6F
         zk9hdJdYr37zMip+kncphMdFC3D0YO19WoaFJGj5n4nEBW3j8/jrVOfLq/J0JknxxvIc
         yF8A==
X-Forwarded-Encrypted: i=1; AL+hErF0S6ALAXywg8L7Y1qNHctk8WGyCAkxA24JBh2e2NiGL8VanoTzZjcfHsmMiA/vgZ1zry7/N0Pnd8E=@vger.kernel.org
X-Gm-Message-State: APuU4Z9UmFzW/rCkZLwXTstCM5NijDR+RMvCNXCJW1oP3cHzgfN8yjXc
	tS7X0zH6QnA2ym3hsytB+q1lOm3qOdoQzEN9287hpQiq0s0VzrELDnMNDbXPffcJv23Bnw+DIaD
	COaqZTUtUOYwczg==
X-Received: from ilbdx10-n1.prod.google.com ([2002:a05:6e02:420a:10b0:51e:1b8:eceb])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:205:b0:6f8:2e98:cfe3 with SMTP id 006d021491bc7-71c5f9f1058mr6897630eaf.10.1797273035788;
 Mon, 14 Dec 2026 10:30:35 -0800 (PST)
Date: Mon, 14 Dec 2026 18:29:35 +0000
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
Message-ID: <20261214182938.3188494-17-dmatlack@google.com>
Subject: [PATCH v2 16/18] selftests/liveupdate: pci: Test bus numbers with pci=hpbussize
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
pci=hpbussize=16, which makes it reserve extra bus numbers below
hotplug bridges, such as QEMU's PCIe ports.

A next kernel that reassigns bus numbers with the same settings as the
first kernel may produce the same numbers again, which the checks in the
next kernel can't tell apart from keeping them. With hpbussize=16 the
reassigned numbers differ. The test uses the switch topology.

On x86, also pass pci=assign-busses so that the next kernel reassigns
bus numbers. The generic host bridge driver used on arm64 and riscv64
always does.

Signed-off-by: David Matlack <dmatlack@google.com>
Acked-by: Pasha Tatashin <tatashin@kernel.org>
---
 .../liveupdate/pci/hpbussize.vmtest.sh          | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)
 create mode 100644 tools/testing/selftests/liveupdate/pci/hpbussize.vmtest.sh

diff --git a/tools/testing/selftests/liveupdate/pci/hpbussize.vmtest.sh b/tools/testing/selftests/liveupdate/pci/hpbussize.vmtest.sh
new file mode 100644
index 000000000000..dc2af8247720
--- /dev/null
+++ b/tools/testing/selftests/liveupdate/pci/hpbussize.vmtest.sh
@@ -0,0 +1,17 @@
+# SPDX-License-Identifier: GPL-2.0
+#
+# Ask the next kernel to reserve extra bus numbers below hotplug bridges, which
+# would change the bus numbers of bridges above a preserved endpoint if they
+# were reassigned.
+
+source "$test_dir/pci/pci_vmtest_lib.sh"
+
+pci_vmtest_preserve_below_switch
+
+# The generic host bridge driver used on arm64 and riscv64 reassigns all bus
+# numbers, but x86 must be asked to.
+if [[ "$arch" == "x86" ]]; then
+	TEST_CMDLINE_STAGE2="pci=assign-busses,hpbussize=16"
+else
+	TEST_CMDLINE_STAGE2="pci=hpbussize=16"
+fi
-- 
2.56.1.987.g2ec0ab4260-goog

