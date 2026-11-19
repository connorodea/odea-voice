import { AudioLines } from "lucide-react";
import { useTranslation } from "react-i18next";

// Retain the export to keep the upstream layout integration small.
const HandyTextLogo = ({
  width,
  height,
  className,
}: {
  width?: number;
  height?: number;
  className?: string;
}) => {
  const { t } = useTranslation();
  return (
    <div
      className={`flex items-center gap-2 ${className ?? ""}`}
      style={{ width, height }}
      aria-label={t("brand.name")}
    >
      <AudioLines className="shrink-0 text-background-ui" size={26} />
      <span className="text-lg font-semibold leading-tight tracking-tight">
        {t("brand.name")}
      </span>
    </div>
  );
};

export default HandyTextLogo;
