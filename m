Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619970;
	b=uO6fMxhif3Hqu62uNlNJtNgsTVTtDHXw2JONPxr34b+diYL9eC+X6FKydJ59Wr3YbZ+t
	 5pzI7OF4vPlOQbFIyqHzQwHmVwXT6fFlp5Z3wR5bWIz+IBudtHkyn0dgBIk92ozkKw6aJ
	 +/yv9igRVnFPHUitUNRULYW6gEIJlcVU1qFiMg2FgS9Kr7TcTKHpX1rXaUEJeBMkBZ4jm
	 m86SOOSsLMHDqXJATbKhlwOyr4QqGjnUWuOrGOLIcSDawxsBXyWY4mkbwDAJj7ABoFpYm
	 NuIojp63rah2IJzDxkfFV3vUxZ2ejQRkFRON4lMAPulVYanH5N8r+sR+0wJ3QkSXahA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619970;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=JXfAxBzEjyTn/EYVTpRTI2L/Dp/H3kZ0plL9rcCLq8U=;
	b=nP9mJNeT0qU6i6fXRnHnjQVFftZzn1oI3h8rYABJ8+4BjncCpQCz8Jc+fv5T9asSrksS
	 vPgdJEeuzCdeM7YPh8SU2CkxfeYKqZjtyFvwCru9yXK7I17xuca9Bvc9xeEJ7w+M9Nx+C
	 tWwx9jLY+5zdWUzvwb+s5ht+QWUWa9YrW1QNOYON6pakH6pOc0zEnjCm7D21xqO5yLhL1
	 YuwDy15ndW8QZpFcSUN0BsV5q1V+Zoe+Lm5qis0zRBik92LNQLF4qTJaCejnCo/eG1HZM
	 8JiwV8Nw0+0WB/qJRd6akD+ZwKQFU8YY0Cm7ZaLHMUwwKB2yoTMgDjPr8hG4jEgWxtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CK5QFKQ3;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C94B606A684
	for <linux-pci@vger.kernel.org>; Wed, 30 Dec 2026 08:39:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C94B606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CK5QFKQ3
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5d60183f9so5455314c88.1
        for <linux-pci@vger.kernel.org>; Wed, 30 Dec 2026 00:39:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798619968; x=1799224768; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JXfAxBzEjyTn/EYVTpRTI2L/Dp/H3kZ0plL9rcCLq8U=;
        b=CK5QFKQ3EslHiQPJrAcfBUhGfPXeWwVhAMxgPdRA7nbz4W+JQP0qxB7LaG1v3vAGoM
         4Dbxisf5ZaHmhwDbf7pw8QvKGFRJqJJ99RzmKD/Bux97HiQPQ3OqHO3c3yQqwujuvd7w
         H1nbiJsJ99N9PrWL0agxoPQ2cXstJxhyqUCweqXO67fwZ0LKYY2Ts8tYVQ7QYkixMMNR
         oigQBXH9LQxyPHYkfQp/cXsEvW/CVsFNWo76KugTIylaAmid1yHMRnYzpVbJObTg1igU
         l+JsJy9gbpv1fifSB0mb2NFdAfc23Mwrrn/YCP4kP4SEJ5wTqNHpzayVjowLSn5xxo4R
         BI9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798619968; x=1799224768;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JXfAxBzEjyTn/EYVTpRTI2L/Dp/H3kZ0plL9rcCLq8U=;
        b=UPimGDs9EHLlhK5+/CBppvv+5vwH3rXMvJTSl36tx+ethJ92hQfS3edhhVmKp6gPPs
         44DShzoRsCFs7u4KjZRzXqXwWX7xs41sqPHxMy6YSqWk+bWoQ5b0eFicCpZRCxJamPri
         N4FzBQFJ182eThxhv0THIBlUC9PmS++ZyG8857LxJWNAdd47gBV9GRb3OgZP7uJz07JC
         r9KdAiqpQoE7bxo5Pvaq1u/pC0fh49TLlH++WfpDgSNC9B7GibTgJCuI4Vb/yxpWnE9O
         7lgA8NBmyahywqK2u5t9sb6qWAmDLr7Lesadj2ZG3qSCJVZZoAqCOmsx38wCxcu7nWrQ
         8CIw==
X-Gm-Message-State: AB4q+uGot/9WCJtEuBRF4xkp1uvaMhZ8vHkwMD2OneTE0A71erXo9/Kn
	KTNhRl406Y6R7Hf+ZqAIEIVYsfjJkdjUSPFf0xNbbm9jouS8DtqPJd2jEN/kVDgT
X-Gm-Gg: AZFdTZchzgNYpoDo1zhRE8rvzTB2UhCoSs220LDFoQExCAuzWaMXUswM2UYC4XnhX23
	zJaQ4d9dpqC8RWI51l1yGVlzx0RJZj2di4D5+5e2yKb5RMqbK8A/bO4nCntOTNPJdnXJUynYu+t
	NZLwth323Ygo9QeLh/zvkpdeq9ji8E3FQQBOQgcYXsPCcvsi5YcZZp2hY+dZNp1t91yfD5WYowF
	/YK+t9iz/w+cBCMIGwYVJ1xC78wuCx+aNNxPY1cEGhZrZ+OO/OfZntzBpdl2JdfsL1dtPtZolpF
	X4OCNBwgVEatJImVVGDRAlhvUd89E46OqYo6Gu414GJfUn9nckl9QqbG/Q0FeLmGcJ1kbs151hL
	/Tf3/8UwNi984hTVohcSYi12iJCpYQOiAeXZm6tvnlKYjZLNu+H8zN7xFGemaR2TfMqnUM0UUuS
	5/zCRg75cZylxraOlaSCpZUfXzAxKJJWZDLwEJxOD5bYKy2+LlJL64Nm2jLzjpJTdgh/nm/phrY
	h8sdLBtynA/ys1gJGnAy3sx2aSrEaz94dYKlUOXKiqEPwD2N7TvJAFp6KDl2ze8gvdmkTbIf55K
	HJ1RrbuPknsoEo8a7VQJXJoxR5WYyqcxG/kfScVN8grqns2z/2xQUKP9brg7w+zfGdt6voHztkB
	MyIpX8y+K1nmI
X-Received: by 2002:a05:701a:699f:20b0:1b2:4e79:bfb0 with SMTP id a92af1059eb24-1c9b8c28015mr23948822c88.23.1798619967569;
        Wed, 30 Dec 2026 00:39:27 -0800 (PST)
Received: from localhost.localdomain ([2804:1254:20a2:ce00:bd5a:6c4c:6f66:e616])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160189a4csm95870786c88.13.2026.12.30.00.39.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 00:39:27 -0800 (PST)
From: Gabriel Gama <operatingsystemsdepression@gmail.com>
To: bhelgaas@google.com
Cc: linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Gabriel Gama <operatingsystemsdepression@gmail.com>
Subject: [PATCH] PCI: Limit Intel SCH EHCI config space accesses
Date: Wed, 30 Dec 2026 05:38:59 -0300
Message-ID: <20261230083900.32306-1-operatingsystemsdepression@gmail.com>
X-Mailer: git-send-email 2.47.3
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

It's 2026 and this damn erratum is still causing system hangs.

Intel SCH erratum 19 states that accessing PCI config space at
0xc0-0xcf, 0xdc-0xdf or 0xf0-0xf3 while EHCI is processing its
schedule may hang the controller or the entire system.

Both D1 and D2 are affected. Intel's resolution: No Fix......

Limit cfg_size to 0xc0 for 8086:8117 so userspace cannot access
these registers through sysfs or /proc/bus/pci.

The PCI PM, debug and EHCI legacy support capabilities are below
0xc0, as documented in 319537-003US, table 35.

Raw PCI config accesses are not covered by this workaround.

Link: https://dtsheet.com/doc/871924/intel-82us15w
Signed-off-by: Gabriel Gama <operatingsystemsdepression@gmail.com>
---

Sending this patch will make my nightmares stop.

--- a/drivers/pci/quirks.c
+++ b/drivers/pci/quirks.c
@@ -560,6 +560,17 @@
 DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_IBM,	PCI_DEVICE_ID_IBM_CITRINE,	quirk_citrine);
 
 /*
+ * Intel SCH erratum 19: accessing config space at 0xc0-0xcf, 0xdc-0xdf
+ * or 0xf0-0xf3 while the EHCI schedule is active may hang the controller.
+ * Limit config space accesses from userspace to below these registers.
+ */
+static void quirk_intel_sch_ehci(struct pci_dev *dev)
+{
+	dev->cfg_size = 0xc0;
+}
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x8117, quirk_intel_sch_ehci);
+
+/*
  * This chip can cause bus lockups if config addresses above 0x600
  * are read or written.
  */
