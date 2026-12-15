Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797376584;
	b=ZQZKTV+m6re9rWDe1Cgat9JIjqAIESwZ17PcSfGigZGpE56VHfnUQWQ3et1eVae7Szyd
	 EyfbY3YijQMzYCgIU9/aHew8nHtx3FxXJO8rqzvq2eaBgHivsTMJoLncVZmI60ELtUG9o
	 LChpH8IyYpkNAViqTi7NV9QWAwpbZ6aSZclEv5TnHpC6TFm41bMEcUQflVIDGcZfNPTuV
	 cHCjA04Gp9n2+PNW0UXyjDr34sZwgzMJva6uWZnA0DeEDiWq+yxSO6GPcPv8TcoUe6/xY
	 GVaWnNRnNVuSVmBhTOeFjF9YDurrWm1WuhQ/tnob3LUTr27FPPT+4QUIjRrSKGha5HQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797376584;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=lMZ19uTR1GEt4kgOhCkZV3LFTGYrLTESO2iq4fxAw+w=;
	b=DArzIYem+q03LgfNOm5mcZ/SUUEoYQyWVnh4xUGTfxNCfS3VcauKgzAqzcyMPWThMTf/
	 t9QnqKP7MImn6btofMUGuqNTpOdZW/QCSZWmBSJ7Px7x8enBhlaSOcgMY+zUpTg0sRkh+
	 KTpo5dgX+Js1oyy15IWT+poXaWv0YXVihTNERh7uVp0+erQwVBv3zhgElPzaGtESS7Qsv
	 yxyarKv9Ev/XhcGJogUNBh8J2ZHne3zNHjMgN9gq63xfbfBjCx0ad09TJew5wxBA7goAX
	 Ut29U+VkZxNxAJXi1jW8w7AYyj2b6zp71SaotPXvGdM1BiL3y/YmS5LEwPXKhlpsvQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=h4sKbKGS;
	arc=none smtp.remote-ip=209.85.215.199
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BC1B606A336
	for <linux-pci@vger.kernel.org>; Tue, 15 Dec 2026 23:16:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BC1B606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=h4sKbKGS
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-ce18f535d81so779883a12.3
        for <linux-pci@vger.kernel.org>; Tue, 15 Dec 2026 15:16:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797376584; x=1797981384; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lMZ19uTR1GEt4kgOhCkZV3LFTGYrLTESO2iq4fxAw+w=;
        b=h4sKbKGSD8Fodr+8XNHDZnCBb5ZELZx+TCL5jaqI0UCoeUjPqV2USFkBo0gydNedIH
         CUskYClnwrQaTw/Hz0acM2EtKi7NndmD9PkFHZgHR41rOAzUWp4/aXHmLiu9tt0cy2TS
         p9iyrEBx313RZ9sU1pLy1imeWpH1MMw77/rplUWIzCAUfZeJY8VapS/yrgUAldZUBiLq
         LIw8XZZNkTdbMlGzjW8DtKn5FJngUT92GlTxUkVELJbmiF6s/exfF7PcbGUI4LlizDiY
         PdsAhNKOAqQ7TSkVF7Fqy0LuYgojBP5Xu968KniRdiA5pfXWBekeNhLod+MpcYYR55x9
         BzBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797376584; x=1797981384;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lMZ19uTR1GEt4kgOhCkZV3LFTGYrLTESO2iq4fxAw+w=;
        b=VTmPMIBEC6ncvjM2WvrW+ZvgjVE8Nc5QSMdTVIzEwWkHAS1ZIE+38xJKr2TVk8C5IY
         w3DukkDnOQdazV2FZWpePgnEANEA6y+rYZaWomu1hE8g+r4on7Utzdq98tqzNeF0ToGS
         /J1GoHpre1gjrWmMrYDyylKcyhpDf94Py3bipfUM5ARBeRiGzzT0DroJxeORn9nnEeBr
         bVctTfZVj39vh0XxevxQsk9NiMewYKdhpE0wypnEUMcasB3wQrd7RkV4laM+e7yfMLN8
         DGXU14MnMUJ2d6khB456T+4od7uacZ01iPajG5IMPkSxTPVb8AFiryM9jsf8bagkdL4r
         OltA==
X-Forwarded-Encrypted: i=1; AL+hErFV8IGoHQyYt75cpZPYCx0mwG927SQEOSrbeODcyKQcVrBN6UP9BgUOrKLnorxqZHWDLzcby+6OM80=@vger.kernel.org
X-Gm-Message-State: AB4q+uEnpLRAboYTOOprIig/o/4NPisYJnn+3xagtkVCG7cWcmMRR5fH
	DqTfBfOSvjMXlN2SY+MTzBJ5HZyCVwhKLiwgjE6SkUZar8nqNYeSbNW3ATpgijigqe8DW8ZZ1j/
	SQr80WULiFszOvP7BSp1W7JMa5ERDC/ffrQ==
X-Received: from pgam5.prod.google.com ([2002:a05:6a02:2b45:b0:ce1:59ea:157e])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a20:10c3:b0:3e1:885f:b4ab with SMTP id adf61e73a8af0-4282da30b48mr658760637.8.1797376583760;
 Tue, 15 Dec 2026 15:16:23 -0800 (PST)
Date: Tue, 15 Dec 2026 23:16:22 +0000
In-Reply-To: <20261204181556.1418843-5-yazen.ghannam@amd.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261204181556.1418843-1-yazen.ghannam@amd.com> <20261204181556.1418843-5-yazen.ghannam@amd.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261215231622.142816-1-rathodpriyank@google.com>
Subject: Re: [PATCH v3 4/6] PCI/FLIT: Add support for the Extended Flit Error Counter
From: Priyank Rathod <rathodpriyank@google.com>
To: Yazen Ghannam <yazen.ghannam@amd.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-acpi@vger.kernel.org, 
	linux-edac@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Yazen,

A couple of quick points I noticed on patch 4:

- Seconding Sashiko's catch on flit_read_cntr_cap(): without checking
  PCI_POSSIBLE_ERROR() on hdr/cap, a 0xffffffff read looks like cap v2h
  with CAP_EXT set and leads to writes at +0x40..+0x48 past a v1h cap.

- One small clarification on Sashiko's counter-clearing note: for the base
  counter, Flit Error Counter[15:8] is ROS and cleared on the 0->1
  transition of EN (PCIe r7.0 Table 7-102), not by writing CNTR_STA. Still
  worth double-checking r7.1 sec 7.7.9.18-20 on whether the Extended
  Counter requires pulsing EXT_CNTR_CTRL1_CLEAR on resume/rearm and whether
  EXT_CNTR_CTRL2 reset defaults are safe to leave untouched.

- In flit_select_cntr(), when disabling the base counter to switch to the
  extended one, any firmware-latched base INTR_GEN (RW1CS) should also be
  cleared; otherwise flit_isr() only checks EXT_CNTR_STA and a shared INTx
  stays stuck.

- In pci_save_flit_state(), checking PCI_POSSIBLE_ERROR() on
  EXT_CNTR_CTRL1/2 prevents a bad save from restoring both base and
  extended counters enabled at the same time.

Thanks,
Priyank
